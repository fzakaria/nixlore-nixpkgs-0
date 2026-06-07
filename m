From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sun, 07 Jun 2026 14:29:01 +0000
Message-ID: <528966.rc3369518037@nixpkgs.nixlore.dev>
In-Reply-To: <528966.r4445252349@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev> <528966.r4445252349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#discussion_r3369518037
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceway/package.nix b/pkgs/by-name/tr/traceway/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "traceway";
> +  version = "1.7.32";

there is a newer 1.7.33
