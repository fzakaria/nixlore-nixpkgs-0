From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-chess: add gnuchess as engine
Date: Fri, 14 Aug 2026 20:21:04 +0000
Message-ID: <503668.rc3786922072@nixpkgs.nixlore.dev>
In-Reply-To: <503668.patch.9bc6d65dab97@nixpkgs.nixlore.dev>
References: <503668@nixpkgs.nixlore.dev> <503668.patch.9bc6d65dab97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503668#discussion_r3786922072
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-chess/package.nix b/pkgs/by-name/gn/gnome-chess/package.nix
> @@ -18,6 +18,7 @@
>    libadwaita,
>    librsvg,
>    pango,
> +  gnuchess,
>  }:

Something like this:

```suggestion
  gnuchess,
  withGnuchess ? true,
}:
```
