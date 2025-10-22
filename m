From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: Split into multiple packages
Date: Wed, 22 Oct 2025 15:57:15 +0000
Message-ID: <454240.rc2452583124@nixpkgs.nixlore.dev>
In-Reply-To: <454240.rc2452298961@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev> <454240.rc2452298961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240#discussion_r2452583124
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5065,6 +5065,9 @@ with pkgs;
>      inherit (emacs.pkgs.melpaStablePackages) irony;
>    };
>  
> +  iroh-relay = callPackage ../tools/networking/iroh/iroh-relay.nix { };
> +  iroh-dns-server = callPackage ../tools/networking/iroh/iroh-dns-server.nix { };

What? I never seen this pattern... Is there any rationale why I would use this?
