From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Tue, 21 Apr 2026 06:43:51 +0000
Message-ID: <511825.rc3115539555@nixpkgs.nixlore.dev>
In-Reply-To: <511825.patch.6c6cee98a0f8@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.patch.6c6cee98a0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3115539555
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3424,7 +3424,7 @@ with pkgs;
>  
>    tldr-hs = haskellPackages.tldr;
>  
> -  tmuxPlugins = recurseIntoAttrs (callPackage ../misc/tmux-plugins { });
> +  tmuxPlugins = recurseIntoAttrs (callPackage ../applications/terminal-multiplexers/tmux-plugins { });

This does probably not belong into this PR.
