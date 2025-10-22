From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: Split into multiple packages
Date: Wed, 22 Oct 2025 16:49:32 +0000
Message-ID: <454240.rc2452716411@nixpkgs.nixlore.dev>
In-Reply-To: <454240.rc2451827235@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev> <454240.rc2451827235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240#discussion_r2452716411
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iroh/iroh-relay.nix b/pkgs/tools/networking/iroh/iroh-relay.nix
> @@ -0,0 +1,12 @@
> +{
> +  callPackage,
> +  ...

Why have it? Literally it's dead code that _you added in_.
You can learn how `callPackage` works here: https://nix.dev/tutorials/callpackage
