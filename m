From: "clarkadamp" <clarkadamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 30 Nov 2025 22:27:05 +0000
Message-ID: <438127.rc2575030457@nixpkgs.nixlore.dev>
In-Reply-To: <438127.rc2404463386@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.rc2404463386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2575030457
X-GitHub-Login: clarkadamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +        enforcement queing.  In essence, sacrificing a small percentage of your
> +        bandwidth to make your overall experience better.
> +
> +        Enabling this really only makes sense when the host terminates
> +        one or more internet connections.
> +
> +        See https://github.com/tohojo/sqm-scripts for more details.
> +      '';

I just ended up removing "Whether to enable" from my description.
