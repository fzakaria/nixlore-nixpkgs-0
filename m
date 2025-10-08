From: "zarkone" <zarkone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maim: add cmake4 build support
Date: Wed, 08 Oct 2025 11:03:41 +0000
Message-ID: <449834.rc2413482477@nixpkgs.nixlore.dev>
In-Reply-To: <449834.rc2413460961@nixpkgs.nixlore.dev>
References: <449834@nixpkgs.nixlore.dev> <449834.rc2413460961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449834#discussion_r2413482477
X-GitHub-Login: zarkone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-bbjV3+41cxAlKCEd1/nvnZ19GhctWOr5Lu4X+Vg3EAk=";
>    };
>  
> +  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];

:pray: done!
