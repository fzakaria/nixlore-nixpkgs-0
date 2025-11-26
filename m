From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofs: init at 0.18.0
Date: Wed, 26 Nov 2025 18:46:12 +0000
Message-ID: <465169.rc2566126378@nixpkgs.nixlore.dev>
In-Reply-To: <465169.patch.c1a4ccb383c0@nixpkgs.nixlore.dev>
References: <465169@nixpkgs.nixlore.dev> <465169.patch.c1a4ccb383c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465169#discussion_r2566126378
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerofs/package.nix b/pkgs/by-name/ze/zerofs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "zerofs";
> +  version = "0.17.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Barre";
> +    repo = "ZeroFS";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
