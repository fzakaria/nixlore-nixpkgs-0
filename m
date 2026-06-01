From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Mon, 01 Jun 2026 20:43:21 +0000
Message-ID: <525608.rc3337059992@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3336039620@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3336039620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3337059992
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-iwUzRHtOmFK8HSaOKPYGiN1dtk4oMXhoGnqTCrYURpc=";
> +
> +  cargoBuildFlags = [ "--features=voice-playback" ];
> +
> +  buildInputs = [
> +    alsa-lib

This project already had a flake in their project. They use alsa for Linux and some other dependencies for macos. I do however not own a macbook and have no way to test for macos
