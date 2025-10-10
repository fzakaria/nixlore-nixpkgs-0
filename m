From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meowhttp: init at 1.0
Date: Fri, 10 Oct 2025 19:28:36 +0000
Message-ID: <450762.rc2421854876@nixpkgs.nixlore.dev>
In-Reply-To: <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
References: <450762@nixpkgs.nixlore.dev> <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450762#discussion_r2421854876
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowhttp/package.nix b/pkgs/by-name/me/meowhttp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "meowhttp";
> +  version = "1.0";
> +  src = fetchFromGitHub {
> +    owner = "maukkis";
> +    repo = "meowHttp";
> +    rev = "838228c4d2791867cc231c835eeffbc43b5b99bf";
> +    sha256 = "sha256-/V9k84Cew9IT63DeuOVG/4KxErbQz3x/6579QZ/eU60=";

```suggestion
    hash = "sha256-/V9k84Cew9IT63DeuOVG/4KxErbQz3x/6579QZ/eU60=";
```
