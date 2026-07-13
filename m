From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Mon, 13 Jul 2026 11:04:54 +0000
Message-ID: <541182.rc3570100872@nixpkgs.nixlore.dev>
In-Reply-To: <541182.patch.5cefe928eef1@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev> <541182.patch.5cefe928eef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182#discussion_r3570100872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
> @@ -11,6 +12,10 @@
>    pytest,
>  }:
>  
> +let
> +  # TODO: remove once #540793 makes it to master

Can't we just merge it to staging-next and wait? Do we really need that this fast?
