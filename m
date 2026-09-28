From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildgrid: init at 0.8.11
Date: Mon, 28 Sep 2026 18:02:03 +0000
Message-ID: <528618.rc4125440326@nixpkgs.nixlore.dev>
In-Reply-To: <528618.rc4122365651@nixpkgs.nixlore.dev>
References: <528618@nixpkgs.nixlore.dev> <528618.rc4122365651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528618#discussion_r4125440326
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildgrid/package.nix b/pkgs/by-name/bu/buildgrid/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +      ];
> +
> +      # Optional import, but fixes some re known bugs & allows advanced regex features
> +      dependencies = with python3Packages; [
> +        regex
> +      ];
> +    }
> +  );

Fixed — split `buildgrid-metering-client` out into a proper `python3Packages` entry: #567957. This branch is now rebased on top of it.
