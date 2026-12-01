From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: fix license
Date: Tue, 01 Dec 2026 07:32:38 +0000
Message-ID: <595190.rc4750669384@nixpkgs.nixlore.dev>
In-Reply-To: <595190.rc4733225331@nixpkgs.nixlore.dev>
References: <595190@nixpkgs.nixlore.dev> <595190.rc4733225331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595190#discussion_r4750669384
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.i-scream.org/libstatgrab/";
>      description = "Library that provides cross platforms access to statistics about the running system";
>      maintainers = [ ];
> -    license = lib.licenses.gpl2;
> +    license = [

I actually wrote those docs :). This is something I've seen some continued confusion on, though, so I've opened #595983 to further clarify that case. You're welcome to wait for that to have feedback/be merged before changing anything, though I'll also note that CI will soon be linting against list-type licenses: https://github.com/NixOS/nixpkgs-vet/pull/316.
