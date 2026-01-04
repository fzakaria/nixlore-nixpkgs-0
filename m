From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sun, 04 Jan 2026 18:24:23 +0000
Message-ID: <475273.rc2659842537@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2659842537
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +  undmg,
> +}:
> +
> +let
> +  pname = "foldersync-desktop";
> +  version = "2.8.3";
> +
> +  sources = {

I don't think the automatic update bot will pick this up without a custom update.sh script
