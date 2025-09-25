From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:31:40 +0000
Message-ID: <444470.rc2378781458@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378781458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4876,6 +4876,7 @@ with pkgs;
>            # temporarily disabled due to breakage;
>            # see https://github.com/NixOS/nixpkgs/pull/243249
>            && !stdenv.targetPlatform.isWindows
> +          && !stdenv.targetPlatform.isCygwin

Just checking: this is being disabled here for the same reason as it was already disabled for other platforms?
