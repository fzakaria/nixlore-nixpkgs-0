From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: 7.0.1 -> 7.1
Date: Tue, 09 Sep 2025 09:57:15 +0000
Message-ID: <440445.c3269884876@nixpkgs.nixlore.dev>
In-Reply-To: <440445@nixpkgs.nixlore.dev>
References: <440445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440445#issuecomment-3269884876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c thank you for the quick merge/review. Could you please add the backport label to this PR? 

It should be fine to backport to 25.05, as this a minor version update and should not contain any significant breaking changes outside the removal of the ntlm helpers.
