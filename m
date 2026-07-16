From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 16 Jul 2026 21:05:07 +0000
Message-ID: <542702.rc3598914823@nixpkgs.nixlore.dev>
In-Reply-To: <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3598914823
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "woxi";
> +  version = "0.2.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-PiG3CNa5fNXBxrM0mhFgR+4GBfpa5bSatBOSpSLFU6k=";


```suggestion
    hash = "sha256-EPbhwIHnzaqexL9U9x2/c4xFmqp4uGZ18ZpvLN/mfbs=";
```
I got a hash mismatch here.
