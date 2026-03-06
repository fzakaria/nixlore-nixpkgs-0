From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Fri, 06 Mar 2026 01:20:19 +0000
Message-ID: <491088.rc2893223098@nixpkgs.nixlore.dev>
In-Reply-To: <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2893223098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/update.nix b/pkgs/by-name/we/webdev/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dart,
> +  nix,
> +}:
> +let
> +  name = "update-webdev";
> +  packageName = "webdev";
> +  packageDir = toString ./.;
> +in

Those can all be inlined
