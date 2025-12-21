From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.2.25 -> 1.2.26
Date: Sun, 21 Dec 2025 04:29:45 +0000
Message-ID: <472833.rc2637537753@nixpkgs.nixlore.dev>
In-Reply-To: <472833.patch.ff1d14b6f21b@nixpkgs.nixlore.dev>
References: <472833@nixpkgs.nixlore.dev> <472833.patch.ff1d14b6f21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472833#discussion_r2637537753
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
> @@ -178,6 +178,11 @@ stdenv.mkDerivation (finalAttrs: {
>        - Send
>        - Surge Filter
>        - Trigger
> +      Matcher plugins:
> +      - Matcher Mono
> +      - Matcher Stereo
> +      - Sidechain Matcher Mono
> +      - Sidechain Matcher Stereo

`Mono` and `Stereo` is applicable to all plugins, maybe just `Matcher` and `Sidechain Matcher` should be included?
