From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reuse: fix build
Date: Tue, 27 Oct 2026 13:50:09 +0000
Message-ID: <579232.rc4389467295@nixpkgs.nixlore.dev>
In-Reply-To: <579232.rc4389143711@nixpkgs.nixlore.dev>
References: <579232@nixpkgs.nixlore.dev> <579232.rc4389143711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579232#discussion_r4389467295
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
> @@ -74,11 +80,10 @@ buildPythonPackage (finalAttrs: {
>      "src/reuse"
>    ];
>  
> -  sphinxBuilders = [
> -    "html"
> -    "man"

As this? Maybe just wait until the staging is merged.
