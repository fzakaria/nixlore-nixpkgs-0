From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove html5lib from check phase dependencies
Date: Tue, 18 Nov 2025 23:13:02 +0000
Message-ID: <463002.rc2539908948@nixpkgs.nixlore.dev>
In-Reply-To: <463002.patch.25a8dee445a3@nixpkgs.nixlore.dev>
References: <463002@nixpkgs.nixlore.dev> <463002.patch.25a8dee445a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463002#discussion_r2539908948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -33,7 +33,6 @@
>    # check phase
>    defusedxml,
>    filelock,
> -  html5lib,

Now we only will receive an error because the package is still used below.
