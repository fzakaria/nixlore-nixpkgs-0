From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Sat, 30 May 2026 10:58:30 +0000
Message-ID: <525608.rc3328588935@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3327121022@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3327121022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3328588935
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "concord";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-y5/KzsJxhi4sZcOZ9ppEzodHYWmyQMIy227Bp+f1nmU=";
> +  };
> +
> +  cargoHash = "sha256-iwUzRHtOmFK8HSaOKPYGiN1dtk4oMXhoGnqTCrYURpc=";
> +
> +  cargoExtraArgs = "--features voice-playback";

Both changes have been applied
