From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Tue, 16 Dec 2025 15:37:23 +0000
Message-ID: <428206.rc2623792781@nixpkgs.nixlore.dev>
In-Reply-To: <428206.patch.c12bf40a8cd8@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.patch.c12bf40a8cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2623792781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
> @@ -0,0 +1,243 @@
> [...]
> +
> +  srcHash = "sha256-7VnU378mDTWI9v+rypfXDAsobphGZf3+bP4tItKEGmY=";
> +  shaderHash = "sha256-uc6FU0df5Xqp6YXEwODULhgUjSQvjRFGvdk+uFB7II0=";
> +  cargoHash = "sha256-S8nwyUw+ehcHPSbu6dY2+4IVKSB7Tp0K/+2aeiQKNBA=";
> +  npmHash = "sha256-D8VCNK+Ca3gxO+5wriBn8FszG8/x8n/zM6/MPo9E2j4=";
> +
> +  brandingRev = "f8b02e68c92f5bbd27626bdd7a51102303b70a40";
> +  brandingHash = "sha256-Q/p04xtYjt8nEKEPcWRGjTvP54fAr3cLlEpZn61IGyQ=";

I myself would inline most of this to the respective places but this is also fine.
