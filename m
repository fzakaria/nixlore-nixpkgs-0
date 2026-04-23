From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Thu, 23 Apr 2026 23:50:32 +0000
Message-ID: <499988.rc3134615002@nixpkgs.nixlore.dev>
In-Reply-To: <499988.patch.36f1458f9ba2@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.patch.36f1458f9ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r3134615002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pname = "framework-control";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ozturkkl";
> +    repo = "framework-control";
> +    tag = finalAttrs.version;
> +    hash = "sha256-xXysqKwHYD5jfbiYddeckj2BE349CYeD20to1BF8jFs=";

```suggestion
    hash = "sha256-2+4RxEDtLf7pnAI35Dykx38JDhZykjNZ+mihBhX0yyI=";
```
Please make sure the vendor hash also matches.
