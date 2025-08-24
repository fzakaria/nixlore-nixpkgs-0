From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel: bazel_6 -> bazel_7; bazel_6: drop
Date: Sun, 24 Aug 2025 16:53:20 +0000
Message-ID: <435096.rc2296735122@nixpkgs.nixlore.dev>
In-Reply-To: <435096.rc2296444417@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev> <435096.rc2296444417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096#discussion_r2296735122
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -43,10 +43,10 @@ buildBazelPackage rec {
>    dontAddBazelOpts = true;
>    removeRulesCC = false;
>  
> -  inherit bazel;
> +  bazel = bazel_7;
>  
>    fetchAttrs = {

Thank you! These Bazel FODs are quite unfortunate…

I have applied both of these patches and credited you as a co‐author on the relevant commits; I hope you don’t mind. I’m verifying the build on `aarch64-linux` and will also check the other builds on `x86_64-linux` to ensure nothing else like this slipped in.
