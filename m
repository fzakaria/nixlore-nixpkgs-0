From: "ArcticNimbat" <ArcticNimbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Wed, 12 Nov 2025 03:08:15 +0000
Message-ID: <460098.rc2516554838@nixpkgs.nixlore.dev>
In-Reply-To: <460098.rc2516190208@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.rc2516190208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2516554838
X-GitHub-Login: ArcticNimbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "openrsc-launcher";
> +  version = "5.29.0";
> +  src = fetchFromGitLab {
> +    owner = "openrsc";
> +    repo = "openrsc";
> +    tag = "ORSC-${version}";
> +    hash = "sha256-e2VXV0xk0Xx2zQNtg20/PwJmwqHvbZlSUZc0wlPO0vA=";
> +  };

UPDATE: I was able to replicate, that is non fatal, just means it hasn't downloaded that game, just click the game and wait a second for the download to automatically start
