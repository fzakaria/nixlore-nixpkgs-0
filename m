From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melmatcheq-lv2: 0.1 -> 0.1-unstable-2025-01-30
Date: Sat, 08 Nov 2025 18:33:56 +0000
Message-ID: <459831.rc2507060112@nixpkgs.nixlore.dev>
In-Reply-To: <459831.patch.a1307f4592cf@nixpkgs.nixlore.dev>
References: <459831@nixpkgs.nixlore.dev> <459831.patch.a1307f4592cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459831#discussion_r2507060112
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melmatcheq-lv2/package.nix b/pkgs/by-name/me/melmatcheq-lv2/package.nix
> @@ -11,13 +11,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "brummer10";
>      repo = "MelMatchEQ.lv2";
> -    rev = "v${version}";
> -    sha256 = "1s805jgb9msxfq9047s7pxrngizb00w8sm4z94iii80ba65rd20x";
> +    rev = "bee24593209d5c53fdafa62cb43aeeab6c5e880f";
> +    hash= "sha256-eceY79s1X0gv0SsC4jJsFh7tq3VxQhcY9/bfJqYUxmk=";

```suggestion
    hash = "sha256-eceY79s1X0gv0SsC4jJsFh7tq3VxQhcY9/bfJqYUxmk=";
```
Apart from the linting this looks good to me.
