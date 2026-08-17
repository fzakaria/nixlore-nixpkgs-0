From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Mon, 17 Aug 2026 17:26:39 +0000
Message-ID: <528976.c5318173902@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#issuecomment-5318173902
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured that would be the case, and unfortunately, nobody turned up to answer [my previous question](https://github.com/NixOS/nixpkgs/pull/528976#issuecomment-4833829901).
> 
> If it's not much trouble to you, you may try throwing the patch into the non-versioned `pkgs/development/compilers/flutter/patches` directory instead, and then testing it against each versioned flutter package (flutter347, flutter341, etc. - you can find all of them [here](https://search.nixos.org/packages?channel=unstable&query=flutter)). Depending on the results, I'll update this PR accordingly.
> 
> Also, I didn't bother attempting this myself both because my hardware is old (resulting in long build times), and because I forgot to.

Hi, it's not too easy for me to test APK builds on versions before 3.44, but I can test that and subsequent versions, and can build the flutter package on the other versions to verify the patch applies.
