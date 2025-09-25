From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 14:25:47 +0000
Message-ID: <444470.rc2379352837@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378781458@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378781458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379352837
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4876,6 +4876,7 @@ with pkgs;
>            # temporarily disabled due to breakage;
>            # see https://github.com/NixOS/nixpkgs/pull/243249
>            && !stdenv.targetPlatform.isWindows
> +          && !stdenv.targetPlatform.isCygwin

Yeah, if I dig through that PR to where the error messages were posted it does seem to fix the same problem, so the comment should still apply.
