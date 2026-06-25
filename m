From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flask-expects-json: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Thu, 25 Jun 2026 23:45:11 +0000
Message-ID: <535276.rc3478318431@nixpkgs.nixlore.dev>
In-Reply-To: <535276.patch.789218b9fbec@nixpkgs.nixlore.dev>
References: <535276@nixpkgs.nixlore.dev> <535276.patch.789218b9fbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535276#discussion_r3478318431
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-expects-json/default.nix b/pkgs/development/python-modules/flask-expects-json/default.nix
> @@ -2,24 +2,29 @@
> [...]
> +
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "Fischerfredl";
>      repo = "flask-expects-json";
> -    rev = version;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
