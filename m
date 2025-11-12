From: "ArcticNimbat" <ArcticNimbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Wed, 12 Nov 2025 02:42:01 +0000
Message-ID: <460098.rc2516503857@nixpkgs.nixlore.dev>
In-Reply-To: <460098.rc2516190208@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.rc2516190208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2516503857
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

hey regarding your error, why is yours searching ".local/share/openrsc/extras/rsctimes" that is not a directory in this project at all
