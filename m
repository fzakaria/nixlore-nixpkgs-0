From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daft: init at 0.7.14
Date: Sun, 31 May 2026 15:06:49 +0000
Message-ID: <526355.rc3330419852@nixpkgs.nixlore.dev>
In-Reply-To: <526355.patch.be6f179c66c8@nixpkgs.nixlore.dev>
References: <526355@nixpkgs.nixlore.dev> <526355.patch.be6f179c66c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526355#discussion_r3330419852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
> @@ -0,0 +1,344 @@
> [...]
> +    substituteInPlace src/daft-distributed/src/lib.rs \
> +      --replace-fail '#![feature(hash_map_macro)]' ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    cargo
> +    cmake
> +    perl

```suggestion
```
