From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmt_{9,10,11,12}: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 19 Nov 2026 03:09:00 +0000
Message-ID: <589113.rc4623848761@nixpkgs.nixlore.dev>
In-Reply-To: <589113.rc4620587369@nixpkgs.nixlore.dev>
References: <589113@nixpkgs.nixlore.dev> <589113.rc4620587369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589113#discussion_r4623848761
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -32,14 +33,16 @@ let
>        src = fetchFromGitHub {
>          owner = "fmtlib";
>          repo = "fmt";
> -        rev = version;
> +        tag = version;

Thanks.
