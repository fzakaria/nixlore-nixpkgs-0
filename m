From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sddm-astronaut: refactor, update, reduce closure size, add qweered as a maintainer
Date: Wed, 04 Mar 2026 00:18:54 +0000
Message-ID: <492325.rc2881144229@nixpkgs.nixlore.dev>
In-Reply-To: <492325.patch.f05295674ba6@nixpkgs.nixlore.dev>
References: <492325@nixpkgs.nixlore.dev> <492325.patch.f05295674ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492325#discussion_r2881144229
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
> @@ -27,9 +27,10 @@ stdenvNoCC.mkDerivation {
>    dontWrapQtApps = true;
>  
>    propagatedBuildInputs = with kdePackages; [

Why should these be propagated in the first place?
