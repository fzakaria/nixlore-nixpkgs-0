From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: replace script with file
Date: Wed, 18 Mar 2026 14:35:12 +0000
Message-ID: <494143.rc2953880030@nixpkgs.nixlore.dev>
In-Reply-To: <494143.patch.dc49e8c9c5c3@nixpkgs.nixlore.dev>
References: <494143@nixpkgs.nixlore.dev> <494143.patch.dc49e8c9c5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494143#discussion_r2953880030
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -378,9 +377,10 @@ in
>              ensureDeletions
>              rulesScript
>              saveDeletionsScript
> +            "false"

What is this for?
