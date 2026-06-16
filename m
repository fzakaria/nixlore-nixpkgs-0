From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Tue, 16 Jun 2026 09:59:25 +0000
Message-ID: <525608.rc3419775216@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3369867297@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3369867297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3419775216
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "concord";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-y5/KzsJxhi4sZcOZ9ppEzodHYWmyQMIy227Bp+f1nmU=";
> +  };
> +
> +  cargoHash = "sha256-iwUzRHtOmFK8HSaOKPYGiN1dtk4oMXhoGnqTCrYURpc=";
> +
> +  buildFeatures = [ "voice-playback" ];

Ahh, I misread this. You're right. I removed it.
