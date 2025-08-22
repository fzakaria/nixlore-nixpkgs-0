From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 22:13:39 +0000
Message-ID: <435964.rc2294839222@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2294794301@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2294794301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294839222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "gnucap modelgen to preprocess, parse and dump vams files";
>      homepage = "http://www.gnucap.org/";
> -    changelog = "https://git.savannah.gnu.org/cgit/gnucap.git/plain/NEWS?h=v${finalAttrs.version}";
> +    changelog = "https://cgit.savannah.gnu.org/cgit/gnucap.git/plain/NEWS?h=v${finalAttrs.version}";

Odd, well, on my end Savannah is consistently very slow to load, it might just be better to remove this changelog attribute entirely since it's redundant.
