From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sun, 26 Jul 2026 18:43:36 +0000
Message-ID: <535595.rc3653166918@nixpkgs.nixlore.dev>
In-Reply-To: <535595.rc3650164019@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.rc3650164019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3653166918
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +          dialtimeout = "10ms";
> +          readtimeout = "10ms";
> +          writetimeout = "10ms";
> +          pool = {
> +            maxidle = 16;
> +            maxactive = 64;
> +            idletimeout = "300s";
> +          };

I'll defer to other reviewers, but I would assume any tuning defaults from >8 years ago are probably far from optimal for modern hardware.
