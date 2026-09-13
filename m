From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nav: split sidebar into {guides,reference}
Date: Sun, 13 Sep 2026 16:24:36 +0000
Message-ID: <560900.rc4000140216@nixpkgs.nixlore.dev>
In-Reply-To: <560900.rc4000105623@nixpkgs.nixlore.dev>
References: <560900@nixpkgs.nixlore.dev> <560900.rc4000105623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560900#discussion_r4000140216
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/nav.json b/doc/nav.json
> @@ -20,8 +20,8 @@
>        ]
>      },
>      {
> -      "label": "Using Nixpkgs",
> -      "id": "part-using",
> +      "label": "Guides",
> +      "id": "guides",

I didn't touch the redirects.json so there are no new load carrying ids someone could link to.
Personally I'd like to get rid of the whole part/chapter/section nonsense. I have a PR for that lined up.
