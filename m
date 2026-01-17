From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Sat, 17 Jan 2026 16:08:29 +0000
Message-ID: <470248.rc2701248686@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2701248686
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    };
> +  };
> +
> +  config = {
> +    boot.isNspawnContainer = true;
> +
> +    # Needed since nixpkgs 7fb2f407c01b017737eafc26b065d7f56434a992 removed the getty unit by default.

```suggestion
    # TODO(arianvp): Remove after https://github.com/NixOS/nixpkgs/pull/480686 is merged
```
