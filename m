From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 11 Feb 2026 13:49:06 +0000
Message-ID: <468728.rc2793398251@nixpkgs.nixlore.dev>
In-Reply-To: <468728.rc2793392476@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.rc2793392476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2793398251
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +let
> +  # Follow upstream
> +  # https://github.com/Stremio/stremio-linux-shell/blob/v1.0.0-beta.13/flatpak/com.stremio.Stremio.Devel.json#L150
> +  cefPinned = cef-binary.override {
> +    version = "138.0.21";
> +    gitRevision = "54811fe";
> +    chromiumVersion = "138.0.7204.101";

This version is already almost one year out of date. The point of removing qt5 webengine is to get rid of wildly outdated chromiums, this is the same thing again.
