From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Wed, 02 Dec 2026 03:31:23 +0000
Message-ID: <580724.rc4764348801@nixpkgs.nixlore.dev>
In-Reply-To: <580724.patch.91afd59da178@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev> <580724.patch.91afd59da178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#discussion_r4764348801
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -154,6 +154,9 @@ goBuild (finalAttrs: {
>    pname = "ollama";
>    version = "0.40.16";
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;

strictDeps is set by buildGoModule, __structuredAttrs is set on master
