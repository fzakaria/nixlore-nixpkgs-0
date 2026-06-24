From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsoncpp: 1.9.7 -> 1.9.8, adopt
Date: Wed, 24 Jun 2026 06:23:33 +0000
Message-ID: <533317.rc3464969814@nixpkgs.nixlore.dev>
In-Reply-To: <533317.patch.1ec1e0a7213f@nixpkgs.nixlore.dev>
References: <533317@nixpkgs.nixlore.dev> <533317.patch.1ec1e0a7213f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533317#discussion_r3464969814
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsoncpp/package.nix b/pkgs/by-name/js/jsoncpp/package.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://github.com/open-source-parsers/jsoncpp";
>      description = "C++ library for interacting with JSON";

We could also add a changelog while we're at it:


```suggestion
    description = "C++ library for interacting with JSON";
    changelog = "https://github.com/open-source-parsers/jsoncpp/releases/tag/${finalAttrs.src.tag}";
```
