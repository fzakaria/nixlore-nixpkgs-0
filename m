From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: init at 3.2.0-unstable-2026-04-29
Date: Tue, 05 May 2026 15:17:45 +0000
Message-ID: <516562.rc3189583658@nixpkgs.nixlore.dev>
In-Reply-To: <516562.patch.95aff6bfd91a@nixpkgs.nixlore.dev>
References: <516562@nixpkgs.nixlore.dev> <516562.patch.95aff6bfd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516562#discussion_r3189583658
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archiveopteryx/package.nix b/pkgs/by-name/ar/archiveopteryx/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  perl,
> +  zlib,
> +  jam,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "archiveopteryx";
> +  version = "0-unstable-2026-04-29";

```suggestion
  version = "3.2.0-unstable-2026-04-29";
```
