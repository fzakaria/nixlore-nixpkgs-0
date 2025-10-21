From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meowhttp: init at 1.0
Date: Tue, 21 Oct 2025 19:37:14 +0000
Message-ID: <450762.rc2449506126@nixpkgs.nixlore.dev>
In-Reply-To: <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
References: <450762@nixpkgs.nixlore.dev> <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450762#discussion_r2449506126
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowhttp/package.nix b/pkgs/by-name/me/meowhttp/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "maukkis";
> +    repo = "meowHttp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-/V9k84Cew9IT63DeuOVG/4KxErbQz3x/6579QZ/eU60=";
> +  };
> +
> +  nativeBuildInputs = [
> +    clang

why is clang in here?
