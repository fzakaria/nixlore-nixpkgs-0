From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyunpan: init at 0.3.7
Date: Thu, 29 Jan 2026 18:04:01 +0000
Message-ID: <483949.rc2742875595@nixpkgs.nixlore.dev>
In-Reply-To: <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
References: <483949@nixpkgs.nixlore.dev> <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483949#discussion_r2742875595
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyunpan/package.nix b/pkgs/by-name/al/aliyunpan/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-tNUXB+pU/0gJL3oG9rdk6J+SvO5ASqkuO+gVZiRdaVg=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/tickstep/aliyunpan/main.Version=${finalAttrs.version}"

```suggestion
    "-X main.Version=v${finalAttrs.version}"
```
