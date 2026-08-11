From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 11 Aug 2026 12:30:44 +0000
Message-ID: <547607.rc3757934286@nixpkgs.nixlore.dev>
In-Reply-To: <547607.rc3757885219@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev> <547607.rc3757885219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#discussion_r3757934286
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +        '';
> +      };
> +
> +      tests = {
> +        inherit (nixosTests) romm;
> +      };
> +
> +      updateScript = nix-update-script { };

Applied manually and squashed into the `romm: init` commit :)
