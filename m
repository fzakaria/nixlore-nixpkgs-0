From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnstat: modernise package and add choco98 as maintainer
Date: Sat, 30 May 2026 23:12:45 +0000
Message-ID: <519911.rc3329445186@nixpkgs.nixlore.dev>
In-Reply-To: <519911.rc3329427767@nixpkgs.nixlore.dev>
References: <519911@nixpkgs.nixlore.dev> <519911.rc3329427767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519911#discussion_r3329445186
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vn/vnstat/package.nix b/pkgs/by-name/vn/vnstat/package.nix
> @@ -13,25 +13,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  __structuredAttrs = true;
> +
>    src = fetchFromGitHub {
>      owner = "vergoh";
>      repo = "vnstat";
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";
>      sha256 = "sha256-Xd3s4Wrtfwis0dxRijeWhfloHcXPUNAj0P91uWi1C3M=";

ack, shouldve caught this one :)
