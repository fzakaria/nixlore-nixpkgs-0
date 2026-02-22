From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Sun, 22 Feb 2026 09:30:38 +0000
Message-ID: <465532.rc2837445248@nixpkgs.nixlore.dev>
In-Reply-To: <465532@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2837445248
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskonaut/package.nix b/pkgs/by-name/di/diskonaut/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-C2pGyTef8IgF2FSBXRlLJCW3IgJ1d+2uxF6nelYF6AM=";
> +
> +  # 1 passed; 44 failed https://hydra.nixos.org/build/148943783/nixlog/1
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  meta = with lib; {

Remove `with lib;` in front of an attribute set.
