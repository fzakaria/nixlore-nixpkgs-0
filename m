From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bazel_7: 7.6.0 -> 7.7.1
Date: Sun, 17 May 2026 13:55:10 +0000
Message-ID: <506108.rc3254744070@nixpkgs.nixlore.dev>
In-Reply-To: <506108.patch.73dced76249c@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev> <506108.patch.73dced76249c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108#discussion_r3254744070
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -47,7 +47,7 @@ buildBazelPackage rec {
>    bazel = bazel_7;
>  
>    fetchAttrs = {
> -    hash = "sha256-G05vlHiOJp4rvQBUj2ffRBuWBA/lpJju8CLiopYJckE=";
> +    hash = lib.fakeHash; # "sha256-G05vlHiOJp4rvQBUj2ffRBuWBA/lpJju8CLiopYJckE=";

Same as above.
