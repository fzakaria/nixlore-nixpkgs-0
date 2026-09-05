From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: fix typos of `asl20` license as `apsl20`
Date: Sat, 05 Sep 2026 18:16:37 +0000
Message-ID: <560052.rc3941603991@nixpkgs.nixlore.dev>
In-Reply-To: <560052.patch.c9527608376c@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev> <560052.patch.c9527608376c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052#discussion_r3941603991
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
> @@ -37,7 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      description = "Live display of current GitHub action runs";
>      mainProgram = "watch_gha_runs";
>      homepage = "https://github.com/nedbat/watchgha";
> -    license = lib.licenses.apsl20;
> +    license = lib.licenses.asl20;

Oops, thanks for this @GraysonTinker.
