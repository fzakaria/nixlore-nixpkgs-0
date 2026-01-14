From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 14 Jan 2026 21:58:14 +0000
Message-ID: <435964.rc2692211483@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2688000325@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2688000325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2692211483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -314,7 +314,8 @@
>      "release-notes.html#sec-nixpkgs-release-26.05-lib-breaking"
>    ],
>    "sec-nixpkgs-release-26.05-lib-deprecations": [
> -    "release-notes.html#sec-nixpkgs-release-26.05-lib-deprecations"
> +    "release-notes.html#sec-nixpkgs-release-26.05-lib-deprecations",
> +    "index.html#fetchfromsavannah"

The intended behavior is to redirect links pointing to fetchFromSavannah documentation to the deprecation section. One can test this by building the documentation (`nix-build docs`) and then trying to navigate to `"index.html#fetchfromsavannah"` and the page should redirect to this section.
