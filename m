From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: use extendMkDerivation
Date: Mon, 26 Jan 2026 20:23:46 +0000
Message-ID: <483532.rc2729124471@nixpkgs.nixlore.dev>
In-Reply-To: <483532.patch.fe2315d7285c@nixpkgs.nixlore.dev>
References: <483532@nixpkgs.nixlore.dev> <483532.patch.fe2315d7285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483532#discussion_r2729124471
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -1,73 +1,63 @@
> [...]
> -    '';
>  
> -    preferLocalBuild = true;
> -  }
> -  // rest
> -)
> +  extendDrvArgs =
> +    _finalAttrs:

(Non-blocking)

Does the prefixing underscore have some special meaning?
