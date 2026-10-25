From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] river-channel: 0.4.1 -> 0.5.2
Date: Sun, 25 Oct 2026 06:20:10 +0000
Message-ID: <578344.rc4369885053@nixpkgs.nixlore.dev>
In-Reply-To: <578344.patch.e04d45a6c947@nixpkgs.nixlore.dev>
References: <578344@nixpkgs.nixlore.dev> <578344.patch.e04d45a6c947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578344#discussion_r4369885053
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
> @@ -32,17 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> -    # wayland-scanner must be placed in buildInputs in order for build to succeed

Can we keep this comment?
