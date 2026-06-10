From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Wed, 10 Jun 2026 21:26:23 +0000
Message-ID: <519448.rc3391615324@nixpkgs.nixlore.dev>
In-Reply-To: <519448.patch.0ef60272654c@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.patch.0ef60272654c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3391615324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empty-pdf/package.nix b/pkgs/by-name/em/empty-pdf/package.nix
> @@ -6,7 +6,9 @@
>  
>  stdenvNoCC.mkDerivation {
>    name = "empty-pdf";
> +
>    __structuredAttrs = true;
> +  strictDeps = true;

Oh ok it was done here.
