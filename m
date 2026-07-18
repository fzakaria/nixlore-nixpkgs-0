From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmputil: 1.0.0 -> 1.1.0
Date: Sat, 18 Jul 2026 09:55:24 +0000
Message-ID: <512433.rc3608129647@nixpkgs.nixlore.dev>
In-Reply-To: <512433.patch.cd06978ff3ee@nixpkgs.nixlore.dev>
References: <512433@nixpkgs.nixlore.dev> <512433.patch.cd06978ff3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512433#discussion_r3608129647
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -1,30 +1,31 @@
>  {
>    blackmagic,
>    lib,
> -  fetchFromGitHub,
> +  fetchFromCodeberg,

```suggestion
  stdenv,
  fetchFromCodeberg,
```
