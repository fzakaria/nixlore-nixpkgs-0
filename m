From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Thu, 30 Apr 2026 02:12:20 +0000
Message-ID: <514568.rc3165267858@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.1937a8a13715@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.1937a8a13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3165267858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-cli/package.nix b/pkgs/by-name/gr/graphite-cli/package.nix
> @@ -39,7 +39,7 @@ buildNpmPackage rec {
>    passthru.updateScript = ./update.sh;
>  
>    meta = {
> -    changelog = "https://graphite.dev/docs/cli-changelog";
> +    changelog = "https://graphite.com/docs/cli-changelog";
>      description = "CLI that makes creating stacked git changes fast & intuitive";
>      downloadPage = "https://www.npmjs.com/package/@withgraphite/graphite-cli";
>      homepage = "https://graphite.dev/docs/graphite-cli";

This one need to be extracted bc `homepage` changed
