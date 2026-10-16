From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Fri, 16 Oct 2026 03:37:00 +0000
Message-ID: <566699.rc4290674937@nixpkgs.nixlore.dev>
In-Reply-To: <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev> <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#discussion_r4290674937
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ovn.md b/nixos/modules/virtualisation/ovn.md
> @@ -0,0 +1,274 @@
> [...]
> +          transport = "ssl";
> +          role = "ovn-controller";
> +        };
> +        administration = {
> +          address = "0.0.0.0";
> +          port = 16642;
> +          transport = "ssl";
> +          role = null;

Sol is telling me that this gives any SSL connection full access just by changing port. I assume it's trusted by the CA, but would that mean controllers could elevate just by changing ports?
