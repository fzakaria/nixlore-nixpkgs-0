From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: fix build
Date: Sun, 07 Dec 2025 14:25:14 +0000
Message-ID: <468683.rc2596346082@nixpkgs.nixlore.dev>
In-Reply-To: <468683.patch.cd6427db01db@nixpkgs.nixlore.dev>
References: <468683@nixpkgs.nixlore.dev> <468683.patch.cd6427db01db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468683#discussion_r2596346082
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -20,12 +20,16 @@ let
>    devenvNixVersion = "2.30.4";
>  
>    devenv_nix =
> -    (nixVersions.git.overrideSource (fetchFromGitHub {

This was bound to cause trouble.
How are the differences nowadays?
I suspect still
- lazy trees (still not there yet, but occasional progress)
- `inputs` restriction

anything else?
