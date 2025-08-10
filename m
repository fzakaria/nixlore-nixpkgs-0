From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sun, 10 Aug 2025 20:30:06 +0000
Message-ID: <432020.rc2265429488@nixpkgs.nixlore.dev>
In-Reply-To: <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2265429488
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -35,9 +40,11 @@ buildNpmPackage (finalAttrs: {
>  
>      rm -f $out/share/gemini-cli/node_modules/@google/gemini-cli
>      rm -f $out/share/gemini-cli/node_modules/@google/gemini-cli-core
> +    rm -f $out/share/gemini-cli/node_modules/@google/gemini-cli-test-utils
>      rm -f $out/share/gemini-cli/node_modules/gemini-cli-vscode-ide-companion
>      cp -r packages/cli $out/share/gemini-cli/node_modules/@google/gemini-cli
>      cp -r packages/core $out/share/gemini-cli/node_modules/@google/gemini-cli-core
> +    cp -r packages/test-utils $out/share/gemini-cli/node_modules/@google/gemini-cli-test-utils

Is this required for runtime or only during the tests ?
