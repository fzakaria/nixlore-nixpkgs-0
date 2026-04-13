From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Mon, 13 Apr 2026 13:48:28 +0000
Message-ID: <487177.rc3073418426@nixpkgs.nixlore.dev>
In-Reply-To: <487177.patch.4b067448c5c1@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev> <487177.patch.4b067448c5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#discussion_r3073418426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goofcord/patchcord-addon.nix b/pkgs/by-name/go/goofcord/patchcord-addon.nix
> @@ -0,0 +1,20 @@
> [...]
> +    repo = "patchcord";
> +    rev = "f2611630f143a53b46514d4916af0971d7aab2b5";
> +    hash = "sha256-VTHS5psVqg4RjSrAs9vPkixsVwwIYE2E4o0vXVN58tE=";
> +  };
> +
> +  cargoHash = "sha256-/IbHvs9SEuulNcWkihwFwaFcqMM0rdFBVjCWgUu7dys=";
> +
> +  doCheck = false;

missing meta
