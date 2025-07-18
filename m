From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secretspec: init at 0.2.0
Date: Fri, 18 Jul 2025 04:45:59 +0000
Message-ID: <426268.rc2214883782@nixpkgs.nixlore.dev>
In-Reply-To: <426268.patch.43a10ca9d439@nixpkgs.nixlore.dev>
References: <426268@nixpkgs.nixlore.dev> <426268.patch.43a10ca9d439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426268#discussion_r2214883782
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-6a3BerjcLn86XCakyYlMm4FUUQTc7iq/hCvZEbHnp4g=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
Already is true, was only necessary for backports to now-EOLed 24.11
