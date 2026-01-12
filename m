From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 08:34:04 +0000
Message-ID: <479126.rc2681278042@nixpkgs.nixlore.dev>
In-Reply-To: <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2681278042
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -142,15 +142,13 @@ stdenv.mkDerivation rec {
>  
>    dontUnpack = true;
>  
> -  ${primaryBinary} = binaryPackage;

Could you please expose the `binaryPackage` in passthru? For example as `unwrapped`. I use it for checking dependencies when updating.
