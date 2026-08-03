From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] calls: 49.1.1 -> 50.0
Date: Mon, 03 Aug 2026 19:53:33 +0000
Message-ID: <548412.rc3707230995@nixpkgs.nixlore.dev>
In-Reply-To: <548412.patch.7702c44339b1@nixpkgs.nixlore.dev>
References: <548412@nixpkgs.nixlore.dev> <548412.patch.7702c44339b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548412#discussion_r3707230995
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
> @@ -123,10 +124,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    };
> +  };
> +
>    meta = {
>      description = "Phone dialer and call handler";
>      longDescription = "GNOME Calls is a phone dialer and call handler. Setting NixOS option `programs.calls.enable = true` is recommended.";
>      homepage = "https://gitlab.gnome.org/GNOME/calls";
> +    changelog = "https://gitlab.gnome.org/GNOME/calls/-/blob/${finalAttrs.version}/NEWS";


```suggestion
    changelog = "https://gitlab.gnome.org/GNOME/calls/-/blob/v${finalAttrs.version}/NEWS";
```
