From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 13:15:22 +0000
Message-ID: <431756.rc2293707654@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270542680@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270542680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2293707654
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -350,7 +417,7 @@ let
>            ++ depsTargetTarget
>            ++ depsTargetTargetPropagated
>          ) == 0;

Do you want me to apply it here? I would prefer to keep it separate to have isolated measurements for it.
