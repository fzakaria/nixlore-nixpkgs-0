From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sddm-astronaut: refactor, update, reduce closure size, add qweered as a maintainer
Date: Tue, 07 Apr 2026 22:21:22 +0000
Message-ID: <492325.rc3048175839@nixpkgs.nixlore.dev>
In-Reply-To: <492325.rc2881144229@nixpkgs.nixlore.dev>
References: <492325@nixpkgs.nixlore.dev> <492325.rc2881144229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492325#discussion_r3048175839
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
> @@ -27,9 +27,10 @@ stdenvNoCC.mkDerivation {
>    dontWrapQtApps = true;
>  
>    propagatedBuildInputs = with kdePackages; [

So sddm can found deps at runtime, its a common thing for all sddm themes, see #492336. I am daily driving this since pr creation (Sorry for late response)
