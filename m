From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Sun, 26 Apr 2026 15:56:12 +0000
Message-ID: <490234.c4322417527@nixpkgs.nixlore.dev>
In-Reply-To: <490234@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#issuecomment-4322417527
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimward Thanks for the review! Adopted all changes as suggested, except one minor modification to the `listen-http` one since that setting shouldn't use a `http://` prefix, and except the nonEmptyString one.

I also moved from `addSSL` to `forceSSL`, since the latter is working fine after confirmed testing.
