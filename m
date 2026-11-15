From: "lineargraph" <lineargraph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmasterpassword{,-wayland}: fix broken char literals
Date: Sun, 15 Nov 2026 19:31:32 +0000
Message-ID: <588590.rc4579877887@nixpkgs.nixlore.dev>
In-Reply-To: <588590.rc4579816347@nixpkgs.nixlore.dev>
References: <588590@nixpkgs.nixlore.dev> <588590.rc4579816347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588590#discussion_r4579877887
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmasterpassword/package.nix b/pkgs/by-name/qm/qmasterpassword/package.nix
> @@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-kNVdE42JFzl6HO84b793gseMhcDyiGzQCmhh6zh2epc=";
>    };
>  
> +  patches = [ ./fix-char-literals.patch ];

oh, that works out better. thank you!
