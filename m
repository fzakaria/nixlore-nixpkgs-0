From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-analyse: drop package
Date: Thu, 17 Sep 2026 01:55:58 +0000
Message-ID: <563810.rc4032382601@nixpkgs.nixlore.dev>
In-Reply-To: <563810.patch.d4e27aed768d@nixpkgs.nixlore.dev>
References: <563810@nixpkgs.nixlore.dev> <563810.patch.d4e27aed768d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563810#discussion_r4032382601
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -70,6 +68,7 @@ lib.makeScope pkgs.newScope (
>        elm-wrap = callPackage ./packages/elm-wrap { };
>      }
>      // lib.optionalAttrs config.allowAliases {
> +      elm-analyse = throw "elmPackages.elm-analyse has not be released since May 2019 so it has been removed." ; # Added 2026-09-16

`nixfmt` doesn't like the space before the semicolon:


```suggestion
      elm-analyse = throw "elmPackages.elm-analyse has not be released since May 2019 so it has been removed."; # Added 2026-09-16
```
