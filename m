From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: provide glyphnames.json
Date: Wed, 07 Oct 2026 14:24:25 +0000
Message-ID: <508732.rc4208099389@nixpkgs.nixlore.dev>
In-Reply-To: <508732.patch.ca073ba9f3fd@nixpkgs.nixlore.dev>
References: <508732@nixpkgs.nixlore.dev> <508732.patch.ca073ba9f3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508732#discussion_r4208099389
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerd-font-patcher/package.nix b/pkgs/by-name/ne/nerd-font-patcher/package.nix
> @@ -21,12 +21,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    patches = [
>      ./use-nix-paths.patch
>    ];
> +  postPatch = ''

Please do the fix in the fixup phase and use $out instead of ../
