From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.avr.buildPackages.gcc: build error e.g. in QMK as -fPIC and -fPIE are added per default
Date: Fri, 14 Nov 2025 02:21:48 +0000
Message-ID: <451396.c3530535706@nixpkgs.nixlore.dev>
In-Reply-To: <451396@nixpkgs.nixlore.dev>
References: <451396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451396#issuecomment-3530535706
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick search in nixpkgs shows that as of a few weeks ago, `whisper` needs to be built without `-fPIE`: 
https://github.com/NixOS/nixpkgs/blob/9d1b4bb10a9216b1b53a7f19e1de915c1d0988aa/pkgs/by-name/wh/whisper/package.nix#L38-L42

I'm not familiar enough with compilers to understand what's going on, perhaps someone else can use the information.

In the meantime, is there a temporary workaround?
