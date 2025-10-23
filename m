From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refresh outdated nixos.org links
Date: Thu, 23 Oct 2025 06:40:26 +0000
Message-ID: <454790.rc2454076350@nixpkgs.nixlore.dev>
In-Reply-To: <454790.patch.e133a8ab7858@nixpkgs.nixlore.dev>
References: <454790@nixpkgs.nixlore.dev> <454790.patch.e133a8ab7858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454790#discussion_r2454076350
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -22,10 +22,10 @@ if missingFeatures != [ ] then
>            curl -L https://nixos.org/nix/install | sh
>  
>      For more information, please see the NixOS release notes at
> -    https://nixos.org/nixos/manual or locally at
> +    https://nixos.org/manual/nixos/stable/release-notes or locally at

no sure if this place should link to stable or unstable manual (sadly there's no such marker in Nixpkgs)
