From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modctl: init at 0.2.2
Date: Mon, 29 Jun 2026 03:55:45 +0000
Message-ID: <534946.rc3489235843@nixpkgs.nixlore.dev>
In-Reply-To: <534946.patch.c80d453e9ced@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev> <534946.patch.c80d453e9ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946#discussion_r3489235843
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-A7s2jM+hR5WgeiWzPjjfS/AJy35x6kzewIucz713zLc=";
> +  };
> +
> +  vendorHash = "sha256-S1ygAZO3bTFi/3pwmNYE7P/Vqg7AVHpH5YRJ3yzzvyo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
-s implies -w
