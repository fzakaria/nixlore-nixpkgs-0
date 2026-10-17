From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: drop
Date: Sat, 17 Oct 2026 08:03:33 +0000
Message-ID: <575167.rc4301984452@nixpkgs.nixlore.dev>
In-Reply-To: <575167.patch.16e010b89f49@nixpkgs.nixlore.dev>
References: <575167@nixpkgs.nixlore.dev> <575167.patch.16e010b89f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575167#discussion_r4301984452
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/s6-networking/default.nix b/pkgs/development/skaware-packages/s6-networking/default.nix
> @@ -8,16 +8,14 @@
>  
>    # Whether to build the TLS/SSL tools and what library to use
>    # acceptable values: "bearssl", "libressl", false

this comment is now wrong. Also, do you have a link or something documenting the supported SSL libs that could be put here?
