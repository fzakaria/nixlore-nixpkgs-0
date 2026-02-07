From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: move libinput to propagatedBuildInputs
Date: Sat, 07 Feb 2026 17:21:49 +0000
Message-ID: <487880.rc2777812724@nixpkgs.nixlore.dev>
In-Reply-To: <487880.patch.a2d3b8091b61@nixpkgs.nixlore.dev>
References: <487880@nixpkgs.nixlore.dev> <487880.patch.a2d3b8091b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487880#discussion_r2777812724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -79,12 +79,15 @@ let
>        ]
>        ++ extraNativeBuildInputs;
>  
> +      propagatedBuildInputs = [
> +        libinput

It'd be nice to justify this in a Nix comment, just like you wrote in the PR description 🙏 .
