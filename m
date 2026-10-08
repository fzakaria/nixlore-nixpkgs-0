From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 13:37:41 +0000
Message-ID: <571418.rc4219628525@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4219628525
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    hash = "sha256-MpvMiONXNd3w/NUQI3xZ8SKJFor42w0sxHHEFHnXgGw=";
> +  };
> +
> +  cargoHash = "sha256-GytJ3eaPf18GDgAPxbKCZ6ibrxzLcnht4KLC/0UxrbM=";
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "photocraft"

Nit: use `"--package=photocraft"` to keep each option together on one line
