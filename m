From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Thu, 09 Oct 2025 22:37:59 +0000
Message-ID: <450455.rc2418101888@nixpkgs.nixlore.dev>
In-Reply-To: <450455.rc2418079661@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.rc2418079661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2418101888
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  electron,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "stoat-desktop";
> +  version = "1.1.9";
> +
> +  src = fetchzip {

As far as I know, while upstream does provide source archives, they require building with Electron Forge — which isn’t practical to reproduce in Nixpkgs. That’s why I used the prebuilt release zip via fetchzip instead
