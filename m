From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusk: init at 0.7.3
Date: Wed, 22 Jul 2026 00:27:17 +0000
Message-ID: <434586.rc3626587321@nixpkgs.nixlore.dev>
In-Reply-To: <434586.patch.0c593116bce7@nixpkgs.nixlore.dev>
References: <434586@nixpkgs.nixlore.dev> <434586.patch.0c593116bce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434586#discussion_r3626587321
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusk/package.nix b/pkgs/by-name/ru/rusk/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "rusk";
> +  version = "0.6.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "tagirov";
> +    repo = "rusk";
> +    tag = finalAttrs.version;
> +    hash = "sha256-gZTnevMzn/L26OoDdYb/i3vL3xcM72cuNht3NU5G7TA=";

```suggestion
    hash = "sha256-KIi37AxDLBO2rHd+kAaQAz2Wbr+FYscrRmPsy1x6QeY=";
```
