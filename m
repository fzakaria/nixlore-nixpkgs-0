From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambu-studio-open and open-bamboo-networking: init
Date: Fri, 10 Jul 2026 15:25:22 +0000
Message-ID: <539750.rc3560056931@nixpkgs.nixlore.dev>
In-Reply-To: <539750.patch.54e48082744c@nixpkgs.nixlore.dev>
References: <539750@nixpkgs.nixlore.dev> <539750.patch.54e48082744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539750#discussion_r3560056931
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-bamboo-networking/package.nix b/pkgs/by-name/op/open-bamboo-networking/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    rev = "v2.1.2";
> +    hash = "sha256-Zl55yjuzQY2fyaKs/zLaJ7a3OONKTDQPaT+DpPURdZI=";
> +  };
> +
> +  cJsonSrc = fetchFromGitHub {
> +    owner = "DaveGamble";
> +    repo = "cJSON";
> +    rev = "v1.7.18";

```suggestion
    tag = "v1.7.18";
```
