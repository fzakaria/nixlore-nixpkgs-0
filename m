From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: preserve stdenv adapter composition
Date: Wed, 26 Aug 2026 23:39:35 +0000
Message-ID: <552016.rc3867549690@nixpkgs.nixlore.dev>
In-Reply-To: <552016@nixpkgs.nixlore.dev>
References: <552016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552016#discussion_r3867549690
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
> @@ -16,6 +16,7 @@ let
>        crossSystem
>        overlays
>        ;
> +    crossOverlays = [ ];

This is no longer needed, fixed by me
