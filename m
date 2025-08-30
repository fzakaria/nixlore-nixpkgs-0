From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.2.1 -> 0.2.2
Date: Sat, 30 Aug 2025 06:04:58 +0000
Message-ID: <438138.rc2311802105@nixpkgs.nixlore.dev>
In-Reply-To: <438138.rc2311774505@nixpkgs.nixlore.dev>
References: <438138@nixpkgs.nixlore.dev> <438138.rc2311774505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438138#discussion_r2311802105
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -7,21 +7,21 @@
> [...]
>  
>    patches = [
>      # FIXME: remove once https://github.com/google-gemini/gemini-cli/pull/5336 is merged
>      ./restore-missing-dependencies-fields.patch
>    ];
>  
> -  npmDepsHash = "sha256-0j6kXlnWg7N23cnmMialZVqyZTAzgPn0VGAqSeYIVZM=";
> +  npmDepsHash = "sha256-IbX4zyX4PDwtLWk/RtVGeK1JZD7HQLF3qcx7Luj0uQQ=";

The upstream fix is already in master, should be included into next release, probably we'll need manual intervention on this patch again
