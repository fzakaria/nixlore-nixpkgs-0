From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu27: init at 27.0.0
Date: Thu, 24 Sep 2026 09:58:54 +0000
Message-ID: <563815.rc4092288345@nixpkgs.nixlore.dev>
In-Reply-To: <563815.patch.c07980ce4222@nixpkgs.nixlore.dev>
References: <563815@nixpkgs.nixlore.dev> <563815.patch.c07980ce4222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563815#discussion_r4092288345
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/27.nix b/pkgs/development/compilers/zulu/27.nix
> @@ -0,0 +1,46 @@
> +{
> +  callPackage,
> +  enableJavaFX ? false,
> +  ...
> +}@args:
> +
> +let
> +  # For Zulu 25, FX and non-FX versions can differ

```suggestion
  # For Zulu 27, FX and non-FX versions can differ
```
