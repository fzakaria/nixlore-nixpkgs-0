From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: fix gcc 15 build error
Date: Fri, 02 Jan 2026 04:50:44 +0000
Message-ID: <476003.rc2656827473@nixpkgs.nixlore.dev>
In-Reply-To: <476003.patch.5a4d98a17551@nixpkgs.nixlore.dev>
References: <476003@nixpkgs.nixlore.dev> <476003.patch.5a4d98a17551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476003#discussion_r2656827473
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pasystray/package.nix b/pkgs/by-name/pa/pasystray/package.nix
> @@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
>        url = "https://sources.debian.org/data/main/p/pasystray/0.8.1-1/debian/patches/0002-Require-X11-backend.patch";
>        sha256 = "sha256-6njC3vqBPWFS1xAsa1katQ4C0KJdVkHAP1MCPiZ6ELM=";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/christophgysin/pasystray/pull/183.patch";

```suggestion
      url = "https://github.com/christophgysin/pasystray/commit/9883809c7956471cf085ae90af4a9831c1234417.patch";
```

Pull link may or may not be stable, who knows
