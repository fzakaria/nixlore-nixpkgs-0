From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] celestia: 1.6.4 -> 1.6.4-unstable-2026-07-02
Date: Tue, 14 Jul 2026 06:32:54 +0000
Message-ID: <540555.rc3576561683@nixpkgs.nixlore.dev>
In-Reply-To: <540555.patch.745c1786e214@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev> <540555.patch.745c1786e214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555#discussion_r3576561683
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celestia/package.nix b/pkgs/by-name/ce/celestia/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  qt6Packages,
> +  callPackage,
> +  celestia-content ? callPackage ./content.nix { },
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "celestia";
> +  version = "1.7.0-unstable-2026-07-02";

Should be the latest upstream version preceding the pinned commit

```suggestion
  version = "1.6.4-unstable-2026-07-02";
```
