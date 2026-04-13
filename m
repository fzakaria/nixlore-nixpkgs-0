From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Mon, 13 Apr 2026 05:29:06 +0000
Message-ID: <506700.rc3071021655@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.8b412e0b16c5@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.8b412e0b16c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3071021655
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1785,6 +1795,7 @@ with pkgs;
>      texliveSmall
>      texliveTeTeX
>      ;
> +  texliveFullWithDocs = texliveFull.overrideAttrs { withDocs = true; };

What was the reason with docs was not on Hydra before?
