From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Mon, 11 Aug 2025 16:49:55 +0000
Message-ID: <431406.rc2267416683@nixpkgs.nixlore.dev>
In-Reply-To: <431406.patch.ae003a5026e6@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev> <431406.patch.ae003a5026e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406#discussion_r2267416683
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datamapplot/default.nix b/pkgs/development/python-modules/datamapplot/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    "test_export_clobber_partial"
> +    "test_export_no_confirm"
> +    "test_bail_stdin_closed"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/TutteInstitute/datamapplot/releases/tag/release-${version}";
> +    description = "A library for presentation and publication ready plots of data maps";

I hate to nitpick on this, it seems that @acid-bong already reviewed most things :sweat_smile:

```suggestion
    description = "library for presentation and publication ready plots of data maps";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes:
> `meta.description` must: [...] Not start with the definite or an indefinite article.
