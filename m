From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Sat, 13 Jun 2026 20:38:15 +0000
Message-ID: <527401.rc3408575530@nixpkgs.nixlore.dev>
In-Reply-To: <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3408575530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [
> +    nodejs # in case scripts are run outside of a pnpm call
> +    pnpmConfigHook
> +    pnpm # At least required by pnpmConfigHook, if not other (custom) phases

```suggestion
    pnpm
```
