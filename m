From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nav: split sidebar into {guides,reference}
Date: Sun, 13 Sep 2026 16:19:02 +0000
Message-ID: <560900.rc4000127353@nixpkgs.nixlore.dev>
In-Reply-To: <560900.patch.97198b5e5afe@nixpkgs.nixlore.dev>
References: <560900@nixpkgs.nixlore.dev> <560900.patch.97198b5e5afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560900#discussion_r4000127353
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/nav.json b/doc/nav.json
> @@ -40,668 +40,662 @@
> [...]
> +          "file": "module-system/module-system.chapter.md"
>          }
>        ]
>      },
>      {
> -      "label": "Languages and frameworks",
> -      "id": "chap-language-support",
> +      "label": "Contributing to Nixpkgs",

Most of this section as moved to with https://github.com/NixOS/nixpkgs/pull/245243.

I'd propose to drop the whole "Contributing to Nixpkgs" tree here for now, since most of it was moved to `pkgs/README.md` anyway.

Can add it back later, maybe in a rephrased and/or lighter way.

I'd like a more general Contributing guide, not nixpkgs specific (this is about the part's title).
