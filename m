From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruiser: init at 5.7.1
Date: Sun, 04 Jan 2026 02:20:39 +0000
Message-ID: <454192.rc2659270162@nixpkgs.nixlore.dev>
In-Reply-To: <454192.patch.d35ea1b9a414@nixpkgs.nixlore.dev>
References: <454192@nixpkgs.nixlore.dev> <454192.patch.d35ea1b9a414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454192#discussion_r2659270162
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruiser/package.nix b/pkgs/by-name/cr/cruiser/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "cruiser";
> +  version = "5.7.1";

5.7.1 got removed https://github.com/devemux86/cruiser/releases

It seems like a pattern to only keep latest releases, that could become a problem
