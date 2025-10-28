From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix build
Date: Tue, 28 Oct 2025 03:00:04 +0000
Message-ID: <456291.rc2467743089@nixpkgs.nixlore.dev>
In-Reply-To: <456291.patch.1d6800c72148@nixpkgs.nixlore.dev>
References: <456291@nixpkgs.nixlore.dev> <456291.patch.1d6800c72148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456291#discussion_r2467743089
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    nativeBuildInputs = [

The failure is in the checkphase right ?
Openssl should be added to nativecheckinputs , unless this has been replaced by something else.
