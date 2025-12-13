From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkbit: init at 6.5.0
Date: Sat, 13 Dec 2025 22:56:08 +0000
Message-ID: <470557.rc2616579660@nixpkgs.nixlore.dev>
In-Reply-To: <470557.patch.eeb676e08056@nixpkgs.nixlore.dev>
References: <470557@nixpkgs.nixlore.dev> <470557.patch.eeb676e08056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470557#discussion_r2616579660
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chkbit/package.nix b/pkgs/by-name/ch/chkbit/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.appVersion=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false;

we generally like to have tests enabled for greater code coverage/ensuring functionality, can you enable them or add a comment explaining why they're disabled?
