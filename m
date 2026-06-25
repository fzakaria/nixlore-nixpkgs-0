From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil-service: install all targets
Date: Thu, 25 Jun 2026 13:38:08 +0000
Message-ID: <534920.rc3474807957@nixpkgs.nixlore.dev>
In-Reply-To: <534920.patch.4b3726de4bbc@nixpkgs.nixlore.dev>
References: <534920@nixpkgs.nixlore.dev> <534920.patch.4b3726de4bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534920#discussion_r3474807957
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddcutil-service/package.nix b/pkgs/by-name/dd/ddcutil-service/package.nix
> @@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ddcutil
>    ];
>  
> +  installTargets = "install-all";

Please add a comment saying exactly what you wrote in the PR's description.
