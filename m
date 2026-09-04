From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 11:25:34 +0000
Message-ID: <557381.rc3933520927@nixpkgs.nixlore.dev>
In-Reply-To: <557381.rc3881383669@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev> <557381.rc3881383669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#discussion_r3933520927
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -450,6 +450,9 @@ let
>    #   meta = checkMeta.commonMeta hostPlatform { inherit validity attrs pos references; };
>    #   validity = checkMeta.assertValidity hostPlatform { inherit meta attrs; };
>    commonMeta =
> +    let
> +      completeMetaProblems' = completeMetaProblems config;

Yeah, not picky.
