From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sun, 21 Sep 2025 14:22:06 +0000
Message-ID: <444693.rc2366252159@nixpkgs.nixlore.dev>
In-Reply-To: <444693.rc2365969740@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.rc2365969740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2366252159
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -34,6 +34,11 @@ in
>        "fontconfig"
>        "penultimate"
>      ] "The corresponding package has removed from nixpkgs.")
> +    (mkRemovedOptionModule [
> +      "hardware"
> +      "amdgpu"
> +      "amdvlk"
> +    ] "'amdvlk' was deprecated by AMD, they suggest using RADV instead.")

Good call.
