From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Fri, 15 Aug 2025 17:20:20 +0000
Message-ID: <433400.rc2279533972@nixpkgs.nixlore.dev>
In-Reply-To: <433400.patch.b9192b4dc310@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.patch.b9192b4dc310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2279533972
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "h2o";
>      repo = "h2o";
> -    rev = "db98b59ba7abfcd1dc9b43ea4b9ad1052aba775e";
> -    sha256 = "sha256-vBA5TWyvtaaBZV4RmfAAA7F34fXNkROS0rbZRpEJgrc=";
> +    rev = "ffab9c49c33b1f0e9aec9804028156aae9db8ef0";
> +    sha256 = "sha256-kdU2p9oUhxGnw8JU9qGjV4mn2jMeSUL0rLgveMs6NiI=";

While at it, you could change to the preferred `hash`:

```suggestion
    hash = "sha256-kdU2p9oUhxGnw8JU9qGjV4mn2jMeSUL0rLgveMs6NiI=";
```
