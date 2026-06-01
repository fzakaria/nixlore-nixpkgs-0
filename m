From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Mon, 01 Jun 2026 17:36:36 +0000
Message-ID: <525608.rc3336033890@nixpkgs.nixlore.dev>
In-Reply-To: <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3336033890
X-GitHub-Login: Pandapip1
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
> +  cargoBuildFlags = [ "--features=voice-playback" ];

```suggestion
  buildFeatures = [ "voice-playback" ];
```

We should probably have a lint for this
