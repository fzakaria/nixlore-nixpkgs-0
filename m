From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 20 Oct 2025 08:03:41 +0000
Message-ID: <451074.rc2444091645@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2426607348@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2426607348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2444091645
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -50,9 +47,11 @@ let
>      pyyaml # (at least for) PyrateWorkbench
>      scipy
>      shiboken6
> +    netgen-mesher

> I think it look's a bit wierd we have a 0004-xxxx.patch while {0002,0003}-xxxx.patch are deleted.
> So it looks better we remove those prefixing number at first?
 
My concern here.
