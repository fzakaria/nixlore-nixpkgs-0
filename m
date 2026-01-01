From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: drop
Date: Thu, 01 Jan 2026 14:19:10 +0000
Message-ID: <451240.rc2656388946@nixpkgs.nixlore.dev>
In-Reply-To: <451240.patch.409ca1f99f30@nixpkgs.nixlore.dev>
References: <451240@nixpkgs.nixlore.dev> <451240.patch.409ca1f99f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451240#discussion_r2656388946
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -17,13 +17,15 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {

`finalAttrs` is unused?
