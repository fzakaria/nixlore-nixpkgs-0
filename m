From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Mon, 31 Aug 2026 20:19:33 +0000
Message-ID: <552347.rc3898037284@nixpkgs.nixlore.dev>
In-Reply-To: <552347.patch.424cb5bde295@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.patch.424cb5bde295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3898037284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -8,6 +8,10 @@
>    openssl,
>    nodejs,
>    nix-update-script,
> +  withSync ? true,
> +  withServer ? true,
> +  withImport ? true,
> +  withLSP ? true,

Why are those extra flags if they do not require extra buildInputs? That's a lot of complexity that is barely tested in the end.
