From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 10:15:21 +0000
Message-ID: <426211.rc2215669754@nixpkgs.nixlore.dev>
In-Reply-To: <426211.rc2215581921@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev> <426211.rc2215581921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#discussion_r2215669754
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-8Lyo7BgypzrHMEcbYlxo/XWwOtBqs2tczYnc3+XEbeA=";
>    };
>  
> -  env = bundlerEnv {
> +  rubyEnv = bundlerEnv {

Changed for all the Ruby packages I touched, thanks!
