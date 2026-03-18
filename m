From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: replace script with file
Date: Wed, 18 Mar 2026 23:24:40 +0000
Message-ID: <494143.rc2956807123@nixpkgs.nixlore.dev>
In-Reply-To: <494143.rc2953880030@nixpkgs.nixlore.dev>
References: <494143@nixpkgs.nixlore.dev> <494143.rc2953880030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494143#discussion_r2956807123
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -378,9 +377,10 @@ in
>              ensureDeletions
>              rulesScript
>              saveDeletionsScript
> +            "false"

I dont think there is any reason for this line to exist and it shouldnt be there.

I suspect it got left over from a previous version of the patch or me testin something. 
It appears to effectively be a noop. 

Sorry, i guess didnt notice it since it didnt break `nixosTests.nftables` or when applying it to my systems..
