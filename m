From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop,trilium-server: 0.97.2 -> 0.98.0 | refactor
Date: Tue, 19 Aug 2025 11:36:19 +0000
Message-ID: <434791.rc2284970051@nixpkgs.nixlore.dev>
In-Reply-To: <434791.rc2284335215@nixpkgs.nixlore.dev>
References: <434791@nixpkgs.nixlore.dev> <434791.rc2284335215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434791#discussion_r2284970051
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
> @@ -26,10 +26,10 @@ let
> [...]
> -  x86_64-linux.sha256 = "12ms6knzaawryf7qisfnj5fj7v1icvkq7r0fpw55aajm7y0mpmf0";
> -  aarch64-linux.sha256 = "0qgvasic531crlckwqn8mm9aimm7kliab2y7i264k60pb8h5spmp";
> -  x86_64-darwin.sha256 = "1dam3ig7z21vi6icd4ww46smgn4d7kis3r51h0r5cvi8mc9ahq1i";
> -  aarch64-darwin.sha256 = "0wysa3kacxryv1g1rmqm4ikjv9hfp1bqjcv1yn8drsi80zscm4lj";
> +  x86_64-linux.sha256 = "0mfmy6zj70z5003yzpj364vycv9sdmvnv43yk0rbvx4giral9d0s";
> +  aarch64-linux.sha256 = "1y1lpznml7rabcy23gj04s42g6hji4qvmmidg98yaaic27cr9dvc";
> +  x86_64-darwin.sha256 = "163f07aa74wl29jk4csbp535rl4shsbxh2f4kkdbzi23m8fvmpx4";
> +  aarch64-darwin.sha256 = "0pg617rb5kh3d3ci2sl25h2dci8p312igdl6sjjxmkr2ph70sbzp";

It shouldn't be too difficult, I don't think. You can use `nix hash convert` to convert the existing hashes.
