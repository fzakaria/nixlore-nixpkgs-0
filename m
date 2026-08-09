From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Sun, 09 Aug 2026 21:14:11 +0000
Message-ID: <550776.rc3745299472@nixpkgs.nixlore.dev>
In-Reply-To: <550776.patch.55bde77ad55e@nixpkgs.nixlore.dev>
References: <550776@nixpkgs.nixlore.dev> <550776.patch.55bde77ad55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550776#discussion_r3745299472
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -14,23 +12,13 @@ telegram-desktop.override {
> [...]
>  
> -      src = fetchFromGitHub {
> -        owner = "AyuGram";
> -        repo = "AyuGramDesktop";
> -        tag = "v${finalAttrs.version}";
> -        hash = "sha256-X0g/zl5pJE8S5rkk7o81LiDNClLEMDyHVxmdoO4X9DE=";
> -        fetchSubmodules = true;
> +      src = fetchurl {

```suggestion
      src = fetchzip {
```

requires a hash update
