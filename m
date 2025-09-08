From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide/nixos: move number typed port options to types.port
Date: Mon, 08 Sep 2025 11:33:41 +0000
Message-ID: <441136.rc2329971293@nixpkgs.nixlore.dev>
In-Reply-To: <441136.rc2329966535@nixpkgs.nixlore.dev>
References: <441136@nixpkgs.nixlore.dev> <441136.rc2329966535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441136#discussion_r2329971293
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postgrey.nix b/nixos/modules/services/mail/postgrey.nix
> @@ -26,7 +26,7 @@ let
>          description = "The address to bind to. Localhost if null";
>        };
>        port = mkOption {
> -        type = natural';
> +        type = port;

Hehe if you look I failed a build on my first push because I quickly scanned for `natural'` didn't see it used so removed it, but missed a spot
