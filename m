From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Tue, 01 Dec 2026 23:35:26 +0000
Message-ID: <587731.c7329536160@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-7329536160
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just managed to reproduce the issue on one of my machines as well. The proposed upstream patch looks reasonable to me. I've applied the upstream review suggestion and opened a PR to vendor the resulting patch: https://github.com/NixOS/nixpkgs/pull/596337.
