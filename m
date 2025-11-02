From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Sun, 02 Nov 2025 17:49:46 +0000
Message-ID: <452229.rc2484928213@nixpkgs.nixlore.dev>
In-Reply-To: <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev> <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#discussion_r2484928213
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    changelog = "https://github.com/varabyte/kobweb-cli/releases/tag/v${version}";
> +    description = "The CLI binary that drives the interactive Kobweb experience.";
> +    mainProgram = "kobweb";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      philippschuetz
> +    ];
> +  };

`meta.platforms` should be set
