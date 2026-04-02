From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] syncyomi: 1.1.4 -> 1.1.7
Date: Thu, 02 Apr 2026 21:56:12 +0000
Message-ID: <504447.rc3030559799@nixpkgs.nixlore.dev>
In-Reply-To: <504447.patch.894ab666b3f2@nixpkgs.nixlore.dev>
References: <504447@nixpkgs.nixlore.dev> <504447.patch.894ab666b3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504447#discussion_r3030559799
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -12,29 +12,29 @@
>  let
>    lockedEsbuild = esbuild.overrideAttrs (

How necessary it is to use a locked version of esbuild?
