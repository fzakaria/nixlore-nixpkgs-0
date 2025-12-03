From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.15.3 -> 0.20.0
Date: Wed, 03 Dec 2025 05:32:21 +0000
Message-ID: <466260.rc2583681269@nixpkgs.nixlore.dev>
In-Reply-To: <466260.patch.8c572fcacf98@nixpkgs.nixlore.dev>
References: <466260@nixpkgs.nixlore.dev> <466260.patch.8c572fcacf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466260#discussion_r2583681269
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upterm/package.nix b/pkgs/by-name/up/upterm/package.nix
> @@ -8,16 +8,16 @@
> [...]
>    pname = "upterm";
> -  version = "0.15.3";
> +  version = "0.19.0";
>  
>    src = fetchFromGitHub {
>      owner = "owenthereal";
>      repo = "upterm";
>      rev = "v${version}";

Could you use `finalAttrs.version` instead of `rec`?
