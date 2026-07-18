From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Sat, 18 Jul 2026 21:10:21 +0000
Message-ID: <543252.rc3609199934@nixpkgs.nixlore.dev>
In-Reply-To: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3609199934
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "xtheeq";
> +    repo = "msnap";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-d6druPJFtUgyDpPShC1PVFbbRUQjmYIOeAMMCeYXXuE=";
> +  };
> +

```suggestion

  buildInputs = [ bashNonInteractive ];
```
See note below (in `installPhase`).
