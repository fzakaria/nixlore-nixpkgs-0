From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-lc-fips-{validated,recommended}: init at 2.0.0 / 3.3.0
Date: Fri, 30 Oct 2026 07:05:28 +0000
Message-ID: <514445.rc4421239524@nixpkgs.nixlore.dev>
In-Reply-To: <514445.patch.cdf7fd95b697@nixpkgs.nixlore.dev>
References: <514445@nixpkgs.nixlore.dev> <514445.patch.cdf7fd95b697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514445#discussion_r4421239524
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix b/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    hash = "sha256-b5N1aHdQYa7O2Mm/8pXz10Xm+iI102cJ1PXrSFLLr7A=";
> +  };
> +
> +  sourceRoot = "aws-lc-${tag}";
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    unzip $src

```suggestion
    unzip $src >/dev/null
```
Same for the other
