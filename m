From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atmos: 1.194.1 -> 1.212.0
Date: Mon, 20 Apr 2026 17:06:31 +0000
Message-ID: <503719.rc3112382814@nixpkgs.nixlore.dev>
In-Reply-To: <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
References: <503719@nixpkgs.nixlore.dev> <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503719#discussion_r3112382814
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
> @@ -3,21 +3,22 @@
> [...]
> -    hash = "sha256-vQVkuvmqVbwvpcfzgNfI0aGKhEIaQC2626nBppoNsuM=";
> +    hash = "sha256-WrZ8DkuCTmhkgDfFGZg/jDOY8LasufFI6tkDbRFHkP0=";
>    };
>  
> -  vendorHash = "sha256-5ScxdWUoxs4unQ0IdTpQ0s6Dr0uOmdaRmYRWknVUGOU=";
> -
> +  vendorHash = "sha256-WHGXjxYWIbcddqtABtImxoXXbWGGt74ngqhFh4RaNlU=";
> +  subPackages = [ "." ];

```suggestion
  subPackages = [ "." ];
  env.CGO_ENABLED = 0;
```
