From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Thu, 02 Jul 2026 23:01:19 +0000
Message-ID: <536419.rc3516527477@nixpkgs.nixlore.dev>
In-Reply-To: <536419.r4621655189@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.r4621655189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3516527477
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -18,7 +18,7 @@ let
>  
>    unpackedIso = runCommand "LEGO_ISLANDI-unpacked" { nativeBuildInputs = [ _7zz ]; } ''
>      mkdir "$out"
> -    7zz x ${legoIslandIso} -o"$out"
> +    ${_7zz}/bin/7zz x ${legoIslandIso} -o"$out"

No, this is a bad change.
