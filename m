From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nav: split sidebar into {guides,reference}
Date: Sun, 13 Sep 2026 16:59:30 +0000
Message-ID: <560900.rc4000225905@nixpkgs.nixlore.dev>
In-Reply-To: <560900.rc4000127353@nixpkgs.nixlore.dev>
References: <560900@nixpkgs.nixlore.dev> <560900.rc4000127353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560900#discussion_r4000225905
X-GitHub-Login: hsjobeki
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

We might need another migration here. Removing it, also removes the URIs leading to dead links.

The current form is not ideal. Having empty headings for the purpose of a tombstoned contributing section.
For the legacy compatibility i would like to resolve this in a future PR like this:
- Bullet list with the old, but invisible anchors.
- Each bullet point says where the content lives now.
- A new contributing guide itself should be rendered somehow - but thats a seperate story.
