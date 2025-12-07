From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wg-ddns: init at 1.3
Date: Sun, 07 Dec 2025 15:26:18 +0000
Message-ID: <463375.rc2596384355@nixpkgs.nixlore.dev>
In-Reply-To: <463375.patch.309590a0f491@nixpkgs.nixlore.dev>
References: <463375@nixpkgs.nixlore.dev> <463375.patch.309590a0f491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463375#discussion_r2596384355
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-ddns/package.nix b/pkgs/by-name/wg/wg-ddns/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-1Q6krfFoeSo6XCUt77x7lwDGvIhtx+oJ6cetpf1Tsj8=";
> +  };
> +
> +  vendorHash = "sha256-VfSLrWuvJF4XwAW2BQGxh+3v9RiWmPdysw/nIdt2A9M=";
> +
> +  meta = {
> +    description = "A lightweight tool that provides DDNS dynamic DNS support for WireGuard";

```suggestion
    description = "Lightweight tool that provides DDNS dynamic DNS support for WireGuard";
```
