From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-vandelay: init at 1.0.2
Date: Fri, 12 Jun 2026 21:43:11 +0000
Message-ID: <530899.rc3406387919@nixpkgs.nixlore.dev>
In-Reply-To: <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
References: <530899@nixpkgs.nixlore.dev> <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530899#discussion_r3406387919
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "vandelay";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-RwcSwgzAqagm4JpNXptnXbHhtl7KoyPoiuSf2kBwzt8=";
> +  };
> +  cargoHash = "sha256-hxnnBy7YpwYhxw1jtGckNt0zU/6sdsXC8geFuwIJjWE=";
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;
> +  doCheck = true;

I believe this is already `true` by default, we can omit

https://github.com/NixOS/nixpkgs/blob/20115f00177bba00963d9ca6ebbdf26171184b0c/pkgs/build-support/rust/build-rust-package/default.nix#L174
