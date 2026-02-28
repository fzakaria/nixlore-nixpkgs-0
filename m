From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: use su from sudo-rs when enabled
Date: Sat, 28 Feb 2026 16:06:05 +0000
Message-ID: <495216.rc2867602289@nixpkgs.nixlore.dev>
In-Reply-To: <495216.patch.949f73fcf983@nixpkgs.nixlore.dev>
References: <495216@nixpkgs.nixlore.dev> <495216.patch.949f73fcf983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495216#discussion_r2867602289
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -22,6 +22,18 @@ in
>        '';
>      };
>  
> +    security.shadow.su.package = lib.mkOption {

Have a look at `lib.mkPackageOption`, which makes this a bit less verbose, you can find examples a bit lower in the same file.
