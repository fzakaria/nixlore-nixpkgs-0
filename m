From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sso-cli: 2.1.0 -> 2.2.4
Date: Sun, 24 May 2026 16:39:14 +0000
Message-ID: <522281.c4529365136@nixpkgs.nixlore.dev>
In-Reply-To: <522281@nixpkgs.nixlore.dev>
References: <522281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522281#issuecomment-4529365136
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems on darwin with sandbox relaxed `__darwinAllowLocalNetworking = true;` is needed to build.

https://discourse.nixos.org/t/darwin-attempt-to-bind-to-random-port-via-port-0-fails/76493/3

---
with that being said, I still think it is good to go. It improves isolation on darwin but hydra builds successfully as its current stands https://hydra.nixos.org/build/329256526 so this should not be a breakage.
