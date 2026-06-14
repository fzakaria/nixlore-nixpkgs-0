From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golazo: derivation improvements
Date: Sun, 14 Jun 2026 22:28:53 +0000
Message-ID: <530925.rc3410359250@nixpkgs.nixlore.dev>
In-Reply-To: <530925.patch.60c95a783773@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev> <530925.patch.60c95a783773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925#discussion_r3410359250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
> @@ -27,12 +27,13 @@ buildGoModule (finalAttrs: {
>      "-X github.com/0xjuanma/golazo/cmd.Version=v${finalAttrs.version}"
>    ];
>  
> -  __structuredAttrs = true;
> -
>    passthru.updateScript = gitUpdater {

passthru should come straight before meta. Please keep the place of strucuredAttrs and write strictDeps next to it. Also the commit message sould probably be set strictDeps instead of add.
