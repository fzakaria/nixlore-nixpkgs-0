From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sat, 10 Jan 2026 10:27:33 +0000
Message-ID: <478650.rc2678533738@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2678533738
X-GitHub-Login: mio-aotearoa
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

I cannot see 3.7.0 tag in upstream repo. a better version number might be 3.6.2-unstable-20260110
