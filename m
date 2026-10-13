From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Tue, 13 Oct 2026 18:49:01 +0000
Message-ID: <572437.c6152754206@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437#issuecomment-6152754206
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Would there be any way to use this locally before it is merged?

I have tried using `pkgs.callPackage magicq.nix {}` but that runs in to infinate recursion (after I add `...` to the end of the arguments)
