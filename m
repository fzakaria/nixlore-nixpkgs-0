From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Mon, 10 Nov 2025 23:16:28 +0000
Message-ID: <459543.rc2512292943@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2512292943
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

> > The idea is to provide a general set of metadata that isn't tailored to a particular SBOM format that provides extensive information of what the package actually is.
> 
> Sounds like RFC146!

So operating system is a category just like internet or file manager is one? I really don't understand how RFC146 is the exact same as this. Categories answer the question of "what does this derivation do?" while types answer the question of "what is inside of this derivation?" Those are very different questions and so we get different answers. I also don't think combining them would be a good idea because of how different they are.
