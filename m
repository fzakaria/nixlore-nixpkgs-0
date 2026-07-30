From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Thu, 30 Jul 2026 05:29:53 +0000
Message-ID: <474935.rc3680235241@nixpkgs.nixlore.dev>
In-Reply-To: <474935.patch.5397fa992814@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev> <474935.patch.5397fa992814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#discussion_r3680235241
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
> @@ -0,0 +1,32 @@
> +{

Please remember to add to `nixos/modules/module-list.nix`
