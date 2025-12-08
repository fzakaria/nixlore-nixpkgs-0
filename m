From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biliass: disable auto update
Date: Mon, 08 Dec 2025 19:19:12 +0000
Message-ID: <469028.rc2599832798@nixpkgs.nixlore.dev>
In-Reply-To: <469028.patch.d66663fa66e7@nixpkgs.nixlore.dev>
References: <469028@nixpkgs.nixlore.dev> <469028.patch.d66663fa66e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469028#discussion_r2599832798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -8,16 +8,17 @@
>    libiconv,
>  }:
>  
> +# nixpkgs-update: no auto update

Add a comment with the reason.
