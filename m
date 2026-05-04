From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Mon, 04 May 2026 10:20:19 +0000
Message-ID: <510895.rc3180835239@nixpkgs.nixlore.dev>
In-Reply-To: <510895.patch.f8bc35b21595@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.patch.f8bc35b21595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3180835239
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/daed.nix b/nixos/tests/daed.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  name = "dae";
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ ccicnce113424 ];
> +  };
> +
> +  nodes.machine =

a container would probably be enough; is there a reason that this needs to be a vm?
