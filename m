From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clip: fix version scheme
Date: Sun, 09 Aug 2026 18:55:40 +0000
Message-ID: <550017.rc3744878585@nixpkgs.nixlore.dev>
In-Reply-To: <550017.rc3744432565@nixpkgs.nixlore.dev>
References: <550017@nixpkgs.nixlore.dev> <550017.rc3744432565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550017#discussion_r3744878585
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage {
>    pname = "clip";
> -  version = "unstable-2022-11-17";
> +  version = "1.0-unstable-2022-07-27";

It's the commit date
