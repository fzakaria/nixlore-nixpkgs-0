From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Tue, 20 Oct 2026 19:49:40 +0000
Message-ID: <531687.rc4329563143@nixpkgs.nixlore.dev>
In-Reply-To: <531687.patch.0abfc85c399a@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev> <531687.patch.0abfc85c399a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#discussion_r4329563143
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
> @@ -1,139 +1,134 @@
> [...]
> +  libxcrypt-legacy,
> +  writableTmpDirAsHomeHook,
> +  lndir,
>  }:
>  
> -buildBazelPackage {
> +let
> +  bazel = bazel_9;

```suggestion
  inherit (mozc) bazel;
```
