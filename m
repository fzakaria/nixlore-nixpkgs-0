From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noiz2sa: init at 0.52
Date: Sat, 21 Nov 2026 02:59:31 +0000
Message-ID: <526632.rc4650189141@nixpkgs.nixlore.dev>
In-Reply-To: <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev> <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632#discussion_r4650189141
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      excludes = [
> +        "src/bulletml/*"
> +        "src/Makefile"
> +      ];
> +      hash = "sha256-EfKX0npjAE2gzdpdth2V0Qamj1BcxyB40IsxNq6KxaQ=";
> +    })
> +    (debianPatch "deg-out-of-range" {
> +      hash = "sha256-4imehhIHC2E9XFzepxdyPE8Ga5DIAb94PmReRNOeEz4=";

```suggestion
      hash = "sha256-UDGCV4epCDzKGd5w7CuChn8lGf52tp6kemHTTL4yJ/M=";
```
