From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lzbench: add maintainer videl
Date: Wed, 23 Jul 2025 02:29:27 +0000
Message-ID: <427583.rc2224181849@nixpkgs.nixlore.dev>
In-Reply-To: <427583.patch.bad9028f071b@nixpkgs.nixlore.dev>
References: <427583@nixpkgs.nixlore.dev> <427583.patch.bad9028f071b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427583#discussion_r2224181849
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzbench/package.nix b/pkgs/by-name/lz/lzbench/package.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
>      description = "In-memory benchmark of open-source LZ77/LZSS/LZMA compressors";
>      license = licenses.free;

```suggestion
    license = with licenses; [ gpl2Only gpl3Only ];
```

https://github.com/inikep/lzbench/pull/158

While you are at it
