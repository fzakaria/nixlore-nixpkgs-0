From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Sat, 05 Dec 2026 08:23:15 +0000
Message-ID: <594969.rc4810002603@nixpkgs.nixlore.dev>
In-Reply-To: <594969.rc4781999524@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev> <594969.rc4781999524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#discussion_r4810002603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -21,14 +21,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "rbw";

Okay. I feel good about merging this pr as is than.
