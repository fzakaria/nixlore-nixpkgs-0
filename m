From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: unpin bun
Date: Sun, 09 Nov 2025 21:24:12 +0000
Message-ID: <460138.rc2508333654@nixpkgs.nixlore.dev>
In-Reply-To: <460138.rc2508320728@nixpkgs.nixlore.dev>
References: <460138@nixpkgs.nixlore.dev> <460138.rc2508320728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460138#discussion_r2508333654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -87,6 +87,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      ./skip-npm-pack.patch
>    ];
>  
> +  postPatch = ''
> +    # don't require a specifc bun version

Fine, this is in subjective land. Don't delay merging because of this.
