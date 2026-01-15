From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Thu, 15 Jan 2026 14:37:13 +0000
Message-ID: <480375.rc2694643886@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2694643886
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,20 +1,11 @@
>  {
>    callPackage,
> -  fetchFromGitLab,
>  }:
>  let
>    common = opts: callPackage (import ./common.nix opts) { };

As above: `opts` is now completely unused making the whole abstraction useless
