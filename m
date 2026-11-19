From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdscribble: 0.25 -> 0.26, versionCheckHook
Date: Thu, 19 Nov 2026 21:23:02 +0000
Message-ID: <587300.rc4635291176@nixpkgs.nixlore.dev>
In-Reply-To: <587300.patch.bfa03511bcba@nixpkgs.nixlore.dev>
References: <587300@nixpkgs.nixlore.dev> <587300.patch.bfa03511bcba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587300#discussion_r4635291176
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdscribble/package.nix b/pkgs/by-name/mp/mpdscribble/package.nix
> @@ -10,46 +10,54 @@
> [...]
> -
>    nativeBuildInputs = [
>      pkg-config
>      meson
>      ninja
>    ];
> +
> +  nativeCheckInputs = [

my mistake, it seems it doesn't run now


```suggestion
  nativeInstallCheckInputs = [
```
