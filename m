From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Tue, 20 Jan 2026 03:07:11 +0000
Message-ID: <475728.rc2706598041@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2706467969@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2706467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2706598041
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "kekeimiku";
> +      repo = "PointerSearcher-X";
> +      rev = "ba2b5eab4856aa4ffb3ece0bd2c7d0917fa4e6ce"; # last commit on pince_fix_32 branch
> +      hash = "sha256-skOM2dx+u7dYbWywaC8dtUuJuXzc4Mm6skBbMfaTwfY=";
> +    };
> +
> +    cargoLock.lockFile = ./libptrscan/Cargo.lock;

The funny thing is that PINCE is actively developed but its dependency is practically dead. May want to talk to upstream about this
