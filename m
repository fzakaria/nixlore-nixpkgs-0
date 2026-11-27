From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: refactor update.sh and add musl support
Date: Fri, 27 Nov 2026 22:50:37 +0000
Message-ID: <594330.rc4724212037@nixpkgs.nixlore.dev>
In-Reply-To: <594330.patch.edae56c7ff1f@nixpkgs.nixlore.dev>
References: <594330@nixpkgs.nixlore.dev> <594330.patch.edae56c7ff1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594330#discussion_r4724212037
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/sources.json b/pkgs/by-name/an/antigravity-cli/sources.json
> @@ -0,0 +1,31 @@
> [...]
> +        "hash": "sha512-oh2y5bdyT9HPMbhcB8zVwuoe+HKJgPR0BB40U7n0FcwZBH8SvTWyi3MPBeGDxNAPvEB+OVeGd9UXbkny5soSuw==",
> +        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.19-6272854199762944/darwin-arm/cli_mac_arm64.tar.gz"
> +      }
> +    },
> +    "aarch64-linux": {
> +      "glibc": {
> +        "hash": "sha512-oCtrC2tj9ULBma5qklLZFrn8MT4vduCayqcv+twrnMgJfZ7adMqq6YMEqQ+ib6FjG+jYrKLWkTgnUsgzY55kNQ==",
> +        "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.19-6272854199762944/linux-arm/cli_linux_arm64.tar.gz"

I'm not on my laptop to verify fully, but I suspect that we might not want to hardcode the versions. But I need to read up on it.
