From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modest: init at 0-unstable-2021-08-03
Date: Wed, 19 Nov 2025 12:34:13 +0000
Message-ID: <462886.rc2541822316@nixpkgs.nixlore.dev>
In-Reply-To: <462886.rc2539932652@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev> <462886.rc2539932652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886#discussion_r2541822316
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modest/package.nix b/pkgs/by-name/mo/modest/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    description = "A fast HTML renderer implemented as a pure C99 library with no outside dependencies";

`meta.description` must:
  - [x] Be short, just one sentence: taken from the about section on the project page: https://github.com/lexborisov/Modest 
  - [x] Be capitalized
  - [ ] Not start with the definite or an indefinite article.
  - [x] Not start with the package name. More generally, it should not refer to the package name.
  - [x] Not end with a period (or any punctuation for that matter).
  - [x] Provide factual information. Avoid subjective language.
