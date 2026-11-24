From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.paste: 3.10.1 -> 3.11.0
Date: Tue, 24 Nov 2026 21:05:48 +0000
Message-ID: <592453.rc4686539581@nixpkgs.nixlore.dev>
In-Reply-To: <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev> <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453#discussion_r4686539581
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
> @@ -5,19 +5,11 @@
>    gobject-introspection,
>    gst_all_1,
>    poppler-utils,
> -  python3Packages,
> +  python3,

```suggestion
  python3Packages,
```
