From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Mon, 15 Jun 2026 16:43:48 +0000
Message-ID: <525608.rc3415093949@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3369867297@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3369867297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3415093949
X-GitHub-Login: acid-bong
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

it is, but you haven't updated this recipe
