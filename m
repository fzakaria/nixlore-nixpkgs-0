From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sat, 10 Jan 2026 17:47:20 +0000
Message-ID: <478650.rc2678852857@nixpkgs.nixlore.dev>
In-Reply-To: <478650.rc2678533738@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.rc2678533738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2678852857
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +  libopus,
> +  tinyxml-2,
> +  qt5, # Needed for musescore 3.X
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "musescore-evolution";
> +  version = "3.7.0";

Well there are no releases on github, but it is named 3.7 to set it apart from the official 3.6.2. Is there something else that would work better? Could we do 3.7.0-unstable-20260110 or something like that?
