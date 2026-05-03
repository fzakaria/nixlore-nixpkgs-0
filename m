From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 08:58:20 +0000
Message-ID: <515904.rc3177878341@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177392305@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177392305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3177878341
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +    "240.0.0.0/4"
> +  ];
> +
> +  # Helper to build a nftables set.
> +  buildSet = type: flags: name: elements: ''
> +    set ${name} {
> +      type ${type}
> +      ${if flags != null then "flags ${flags}" else ""}

Agree
