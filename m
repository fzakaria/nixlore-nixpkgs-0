From: "Nikisys" <Nikisys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lunar-Client Version 3.5.3 update
Date: Thu, 06 Nov 2025 05:51:08 +0000
Message-ID: <458972.rc2497568585@nixpkgs.nixlore.dev>
In-Reply-To: <458972.rc2496478186@nixpkgs.nixlore.dev>
References: <458972@nixpkgs.nixlore.dev> <458972.rc2496478186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458972#discussion_r2497568585
X-GitHub-Login: Nikisys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
> @@ -21,8 +21,6 @@ appimageTools.wrapType2 rec {
>        contents = appimageTools.extract { inherit pname version src; };
>      in
>      ''
> -      wrapProgram $out/bin/lunarclient \

Because it didn't work otherwise
