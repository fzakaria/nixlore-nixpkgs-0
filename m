From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Mon, 17 Nov 2025 04:16:57 +0000
Message-ID: <459764.rc2532644328@nixpkgs.nixlore.dev>
In-Reply-To: <459764.patch.eba382e248bb@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev> <459764.patch.eba382e248bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#discussion_r2532644328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-delete-all-messages/package.nix b/pkgs/by-name/te/telegram-delete-all-messages/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "telegram-delete-all-messages";
> +  version = "v0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pengwius";
> +    repo = "telegram-delete-all-messages";
> +    rev = "0e4560fa09b472fd3fa6510e30122a0c17aca6bb";
> +    sha256 = "10myiz69wc2dnvg8ms4c1s9qqnsx51jkjxabmsa8ksc7rmr8ii2k";

```suggestion
    tag = "v${version}";
    sha256 = "sha256-U8SIcs2H6YmUrkt1OWUoXVuMkw6M6Iretk0wnsyPvoI=";
```
