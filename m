From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Thu, 03 Dec 2026 08:40:13 +0000
Message-ID: <594969.rc4781999524@nixpkgs.nixlore.dev>
In-Reply-To: <594969.patch.39f72dc93dc5@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev> <594969.patch.39f72dc93dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#discussion_r4781999524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -21,14 +21,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "rbw";

If the project maintainer is uneasy replacing the package name, we could also generate a warning (`warnOnInstantiate`) for the old one and point people to try the other package and than after some month drop this package?
