From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 01:37:25 +0000
Message-ID: <467688.rc2596803365@nixpkgs.nixlore.dev>
In-Reply-To: <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2596803365
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "geode-cli";
> +  version = "3.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "geode-sdk";
> +    repo = "cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
https://github.com/NixOS/nixpkgs/blob/b7da1723356bf97098dc5fd2e86d9a4db43cddaa/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771
