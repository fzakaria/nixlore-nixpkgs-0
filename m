From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 15:09:45 +0000
Message-ID: <460052.rc2508112556@nixpkgs.nixlore.dev>
In-Reply-To: <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2508112556
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-ljNoAaqXAVbnF/9RbXdWvJAac8sh0W3v53YtgiNQEng=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.maturinBuildHook
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    rustc

```suggestion
```
Maturin hook already propagates them: https://github.com/NixOS/nixpkgs/blob/646010d9cbd58497d95b59d3ecc76c271b316948/pkgs/build-support/rust/hooks/default.nix#L118-L122
