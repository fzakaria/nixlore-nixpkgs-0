From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 11.7.0 -> 11.8.1
Date: Mon, 15 Jun 2026 18:51:20 +0000
Message-ID: <532052.rc3415804813@nixpkgs.nixlore.dev>
In-Reply-To: <532052.patch.198b92d5b189@nixpkgs.nixlore.dev>
References: <532052@nixpkgs.nixlore.dev> <532052.patch.198b92d5b189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532052#discussion_r3415804813
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -265,7 +265,7 @@ buildMattermost rec {
>        buildPhase = ''
>          runHook preBuild
>  
> -        for ws in platform/{types,client,components,shared} channels; do
> +        for ws in platform/{types,client,shared,components} channels; do

This is the order that they used in package.json forever, fixed here.
