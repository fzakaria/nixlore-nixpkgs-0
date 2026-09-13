From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creek: 0.4.3 -> 0.4.4
Date: Sun, 13 Sep 2026 17:38:26 +0000
Message-ID: <546467.rc4000335985@nixpkgs.nixlore.dev>
In-Reply-To: <546467.patch.535fbed729c3@nixpkgs.nixlore.dev>
References: <546467@nixpkgs.nixlore.dev> <546467.patch.535fbed729c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546467#discussion_r4000335985
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
> @@ -12,19 +13,27 @@
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "0000-consume-status-line-delimiter-and-reset-the-status-buffer.patch";
> +      url = "https://github.com/nmeum/creek/commit/037d2d0a3b382743e5fd0a1a913b9c7df0921b81.patch";
> +      hash = "sha256-eJ30s1QS/v+g8VjxXkrCGaXkOEyw3EfpBngIHoGfML0=";
> +    })

since this is unmerged the url is prone to go 404.
Consider vendoring the patch and link to the PR. (is it https://github.com/nmeum/creek/pull/14)?
