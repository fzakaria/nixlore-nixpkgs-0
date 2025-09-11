From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 12:52:50 +0000
Message-ID: <442025.rc2340711189@nixpkgs.nixlore.dev>
In-Reply-To: <442025@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2340711189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tonalite/default.nix b/pkgs/development/python-modules/tonalite/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/Tiqets/tonalite";
> +    description = "Simple creation of data classes from dictionaries.";

```suggestion
    description = "Simple creation of data classes from dictionaries";
```
