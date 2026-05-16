From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiles-tui-file-manager: init at 14.61.0
Date: Sat, 16 May 2026 19:00:10 +0000
Message-ID: <520803.rc3253313484@nixpkgs.nixlore.dev>
In-Reply-To: <520803.patch.e8a739d988a7@nixpkgs.nixlore.dev>
References: <520803@nixpkgs.nixlore.dev> <520803.patch.e8a739d988a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520803#discussion_r3253313484
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiles-tui-file-manager/package.nix b/pkgs/by-name/ti/tiles-tui-file-manager/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hash = "sha256-Apxfv4u88KuPGxdOXbCZAfvMbqjxAn2Mpsgk/+KaLtQ=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  cargoHash = "sha256:0000000000000000000000000000000000000000000000000000000000000000";

IIUC, we do not need to specify `cargoHash` when vendoring the lockfile. Although, ideally we _don't_ vendor the lockfile and instead use upstream's.
