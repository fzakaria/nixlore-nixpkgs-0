From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Thu, 07 May 2026 13:29:56 +0000
Message-ID: <505103.rc3201781770@nixpkgs.nixlore.dev>
In-Reply-To: <505103.patch.7d318dfe3b95@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.patch.7d318dfe3b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3201781770
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -24,19 +26,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
>      installShellFiles
>      nodejs
>    ];
>  
> +  buildInputs = [
> +    bashNonInteractive # needed for node-gyp wrapper script

Can you explain where is this node-gyp wrapper script?
