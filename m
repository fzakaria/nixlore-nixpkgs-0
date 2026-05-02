From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 02 May 2026 13:58:00 +0000
Message-ID: <506700.rc3176722674@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3071021655@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3071021655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3176722674
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1785,6 +1795,7 @@ with pkgs;
>      texliveSmall
>      texliveTeTeX
>      ;
> +  texliveFullWithDocs = texliveFull.overrideAttrs { withDocs = true; };

This is now rebased on master, can be merged if you are all happy with it.
