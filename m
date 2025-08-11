From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Mon, 11 Aug 2025 02:48:33 +0000
Message-ID: <432020.rc2265579700@nixpkgs.nixlore.dev>
In-Reply-To: <432020.rc2265429488@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.rc2265429488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2265579700
X-GitHub-Login: bdim404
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

@ljxfstorm @drupol I think we should not remove it, because this update may be temporary. After the official update patch is released, this test-utils will definitely not be removed. We cannot apply patches to every version.
