From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.customisation: small performance improvements for `extendDerivation`
Date: Sun, 31 May 2026 15:52:08 +0000
Message-ID: <520652.rc3330503854@nixpkgs.nixlore.dev>
In-Reply-To: <520652.patch.4906fe469ee1@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev> <520652.patch.4906fe469ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652#discussion_r3330503854
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -402,20 +402,29 @@ rec {
>      in
>      condition: passthru: drv:
>      let
> +      mkOutput =

Could you squash this into the first commit, so we're not duplicating the thing and then immediately unduplicating it?
