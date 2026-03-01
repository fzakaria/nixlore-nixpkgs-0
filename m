From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.3
Date: Sun, 01 Mar 2026 19:19:57 +0000
Message-ID: <455441.rc2869693297@nixpkgs.nixlore.dev>
In-Reply-To: <455441.patch.033ce4d4815b@nixpkgs.nixlore.dev>
References: <455441@nixpkgs.nixlore.dev> <455441.patch.033ce4d4815b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455441#discussion_r2869693297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleonultragui/package.nix b/pkgs/by-name/ch/chameleonultragui/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  sourceRoot = "${src.name}/chameleonultragui";
> +
> +  # curl https://raw.githubusercontent.com/GameTec-live/ChameleonUltraGUI/main/chameleonultragui/pubspec.lock | yq > pubspec.lock.json
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +  gitHashes = lib.importJSON ./git_hashes.json;
> +
> +  nativeBuildInputs = [
> +    makeWrapper

not used
