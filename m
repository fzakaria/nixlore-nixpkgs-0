From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macshot: init at 4.0.4
Date: Mon, 20 Apr 2026 11:43:52 +0000
Message-ID: <506894.rc3110350854@nixpkgs.nixlore.dev>
In-Reply-To: <506894.patch.1b27481c417a@nixpkgs.nixlore.dev>
References: <506894@nixpkgs.nixlore.dev> <506894.patch.1b27481c417a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506894#discussion_r3110350854
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  stdenvNoCC,
> +  fetchurl,
> +  _7zz,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "MacShot";

```suggestion
  pname = "macshot";
```
see [naming conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
