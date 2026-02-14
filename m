From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Sat, 14 Feb 2026 23:50:19 +0000
Message-ID: <490383.rc2808122948@nixpkgs.nixlore.dev>
In-Reply-To: <490383.rc2807914246@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.rc2807914246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2808122948
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,49 +1,145 @@
> [...]
> -    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> -in
> -stdenv.mkDerivation {
> +
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "bilibili";
> -  inherit src version;
> +  version = "1.17.5-unstable-20260208";

this commit doesn't have a tag and I am using this commit : https://github.com/msojocs/bilibili-linux/commit/ac81f90e1b5cf203956276f487a97ccfb6a9a38f
