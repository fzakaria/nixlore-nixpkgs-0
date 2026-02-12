From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: enable plugin updates
Date: Thu, 12 Feb 2026 07:00:15 +0000
Message-ID: <489516.rc2797088325@nixpkgs.nixlore.dev>
In-Reply-To: <489516.rc2797063229@nixpkgs.nixlore.dev>
References: <489516@nixpkgs.nixlore.dev> <489516.rc2797063229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489516#discussion_r2797088325
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      wrapProgram $out/bin/claude \
>        --set DISABLE_AUTOUPDATER 1 \
> +      --set FORCE_AUTOUPDATE_PLUGINS 1 \

Yes, you can use `--set-default`. I'll change that!
