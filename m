From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Sun, 22 Mar 2026 15:46:59 +0000
Message-ID: <501153.rc2971685313@nixpkgs.nixlore.dev>
In-Reply-To: <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2971685313
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  nodejs_24,
> +  pnpmConfigHook,
> +  pnpm_10,
> +  electron_40,
> +
> +  nodejs ? nodejs_24,
> +  pnpm ? pnpm_10.override { nodejs = nodejs; },
> +  electron ? electron_40,

the `?` operator means that these will fallback to whatever follows it if no value is set. but nodejs, pnpm and electron always have default values so they will never use the values on the right hand side of the `?`
