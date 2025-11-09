From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: unpin bun
Date: Sun, 09 Nov 2025 21:08:10 +0000
Message-ID: <460138.rc2508326343@nixpkgs.nixlore.dev>
In-Reply-To: <460138.rc2508320728@nixpkgs.nixlore.dev>
References: <460138@nixpkgs.nixlore.dev> <460138.rc2508320728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460138#discussion_r2508326343
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -87,6 +87,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      ./skip-npm-pack.patch
>    ];
>  
> +  postPatch = ''
> +    # don't require a specifc bun version

I disagree. If there are multiple substitutes in postPatch, each requiring a different comment, that makes it hard to read.
