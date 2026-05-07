From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: 6.7.5.6891 -> 7.0.0.1666 , drop maintainership
Date: Thu, 07 May 2026 00:23:26 +0000
Message-ID: <509222.rc3198279451@nixpkgs.nixlore.dev>
In-Reply-To: <509222.patch.ac8206b02052@nixpkgs.nixlore.dev>
References: <509222@nixpkgs.nixlore.dev> <509222.patch.ac8206b02052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509222#discussion_r3198279451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -160,41 +159,37 @@ let
>      pkgs:
>      [

nit: we could use with pkgs; here
