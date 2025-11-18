From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 18 Nov 2025 18:25:55 +0000
Message-ID: <459543.rc2539254751@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2539254751
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/package-types.nix b/lib/package-types.nix
> @@ -0,0 +1,12 @@
> [...]
> +  "library"
> +  "container"
> +  "operating-system"
> +  "device-driver"
> +  "firmware"
> +  "file"
> +  "data"
> +] lib.id

Ok, I'm trying to understand the comment. A "derivation only contains what amounts to a build recipe" is kinda why this PR exists. An eval based way to determine what sort of outputs we get makes sense. `meta.types` indicates what a derivation's outputs contains.
