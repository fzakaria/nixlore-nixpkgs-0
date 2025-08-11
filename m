From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: 0-unstable-2024-12-17 -> 0.2.0
Date: Mon, 11 Aug 2025 13:56:34 +0000
Message-ID: <431420.rc2266859871@nixpkgs.nixlore.dev>
In-Reply-To: <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
References: <431420@nixpkgs.nixlore.dev> <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431420#discussion_r2266859871
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
> @@ -5,19 +5,19 @@
> [...]
> +  version = "v0.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "Thumuss";
>      repo = "utpm";
> -    rev = "6c2cabc8e7e696ea129f55aa7732a6be63bc2319";
> -    hash = "sha256-uuET0BG2kBFEEWSSZ35h6+tnqTTjEHOP50GR3IkL+CE=";
> +    tag = finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
