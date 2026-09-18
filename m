From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-mahjongg: 49.1.1 -> 51.0
Date: Fri, 18 Sep 2026 20:14:08 +0000
Message-ID: <564416.rc4050360005@nixpkgs.nixlore.dev>
In-Reply-To: <564416.patch.906ded2f2e8c@nixpkgs.nixlore.dev>
References: <564416@nixpkgs.nixlore.dev> <564416.patch.906ded2f2e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564416#discussion_r4050360005
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
> @@ -9,32 +9,30 @@
> [...]
>    nativeBuildInputs = [
>      meson
>      ninja
>      vala
> +    appstream
>      desktop-file-utils
>      pkg-config
> -    libxml2

Please add back libxml2. From the build logs:

```
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
```
