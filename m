From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberia: init at 0.2.8
Date: Fri, 21 Aug 2026 19:11:49 +0000
Message-ID: <515090.rc3832981305@nixpkgs.nixlore.dev>
In-Reply-To: <515090.rc3383886719@nixpkgs.nixlore.dev>
References: <515090@nixpkgs.nixlore.dev> <515090.rc3383886719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515090#discussion_r3832981305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyberia/package.nix b/pkgs/by-name/cy/cyberia/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +  cargoHash = "sha256-LM/bqklNHIIFdhSYT4ndtB9j3uX7XYWL5fHZTxyeJ84=";
> +
> +  npmDeps = fetchNpmDeps {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";

Apparently this fetcher does not have it, only all other JavaScript package managers...
