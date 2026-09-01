From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Tue, 01 Sep 2026 18:29:45 +0000
Message-ID: <558575.rc3907128502@nixpkgs.nixlore.dev>
In-Reply-To: <558575.patch.c7f7cc588758@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.patch.c7f7cc588758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3907128502
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -66,6 +68,19 @@ buildNpmPackage (finalAttrs: {
>      npx tsgo -p packages/client/tsconfig.build.json
>      npm run build --workspace=packages/coding-agent
>  
> +    pushd packages/coding-agent

Shouldn't we be removing some of the old build instructions? Do we need to build with both npm and bun?
