From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclip: 3.2.3 -> 3.2.4
Date: Wed, 29 Jul 2026 15:38:11 +0000
Message-ID: <545144.rc3675845340@nixpkgs.nixlore.dev>
In-Reply-To: <545144.patch.bf916636a208@nixpkgs.nixlore.dev>
References: <545144@nixpkgs.nixlore.dev> <545144.patch.bf916636a208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545144#discussion_r3675845340
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
> @@ -2,20 +2,31 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-LiqhJNt6wSSmwJ6kQJQpIHXYjdQI9eR2rrqkYPZknrQ=";
> +    hash = "sha256-ggetthpQj6XdhwPHrx9piTB4/eIEqNYEc5nsWJ8EpJQ=";
>    };
>  
> +  patches = [
> +    # use pillow-heif instead of pi-heif as it has been discontinued
> +    # https://github.com/bigcat88/pillow_heif/pull/431

```suggestion
    # https://github.com/yurijmikhalevich/rclip/pull/289
```
