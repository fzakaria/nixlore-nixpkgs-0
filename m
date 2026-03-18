From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stax: init at v0.25.1
Date: Wed, 18 Mar 2026 21:01:18 +0000
Message-ID: <496630.rc2956234449@nixpkgs.nixlore.dev>
In-Reply-To: <496630.patch.3c89e4efb877@nixpkgs.nixlore.dev>
References: <496630@nixpkgs.nixlore.dev> <496630.patch.3c89e4efb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496630#discussion_r2956234449
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # the version can be found in flake.nix of the source code
> +  version = "0.25.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cesarferreira";
> +    repo = "stax";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-HHunRVDoijBOcIzj0xknj2O+m+A1nmkkxu97XZcvmJw=";

Sorry i missed that one! 😓 
```suggestion
    hash = "sha256-HHunRVDoijBOcIzj0xknj2O+m+A1nmkkxu97XZcvmJw=";
```
