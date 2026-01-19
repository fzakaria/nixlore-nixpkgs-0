From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] rke2: update all packages
Date: Mon, 19 Jan 2026 09:17:42 +0000
Message-ID: <481167.rc2703899117@nixpkgs.nixlore.dev>
In-Reply-To: <481167.rc2702722793@nixpkgs.nixlore.dev>
References: <481167@nixpkgs.nixlore.dev> <481167.rc2702722793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481167#discussion_r2703899117
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -50,6 +52,6 @@ rec {
>    ) extraArgs;
>  
>    # Automatically set by update script
> -  rke2_stable = rke2_1_33;
> +  rke2_stable = rke2_1_34;

Sounds sensible. Would be great if you can make the PR!
