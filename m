From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.globus-sdk: 3.63.0 -> 4.3.1
Date: Sat, 07 Feb 2026 04:48:59 +0000
Message-ID: <448486.rc2777019906@nixpkgs.nixlore.dev>
In-Reply-To: <448486.rc2777007592@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev> <448486.rc2777007592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486#discussion_r2777019906
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -62,6 +67,8 @@ python3Packages.buildPythonApplication rec {
>        --zsh completions/zsh/_globus
>    '';
>  
> +  __darwinAllowLocalNetworking = true;
> +

Could you help me test if it work on darwin?
