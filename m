From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-kvrocks-exporter: init at 1.0.9
Date: Wed, 13 May 2026 08:29:43 +0000
Message-ID: <511657.rc3232667440@nixpkgs.nixlore.dev>
In-Reply-To: <511657.patch.2f0dcf83cba8@nixpkgs.nixlore.dev>
References: <511657@nixpkgs.nixlore.dev> <511657.patch.2f0dcf83cba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511657#discussion_r3232667440
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix b/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  kvrocks,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "kvrocks_exporter";

```suggestion
  pname = "prometheus-kvrocks-exporter";
```

https://github.com/NixOS/nixpkgs/blob/01513a8ddaa46b01eb849210b4baeee1a73d58f9/pkgs/README.md?plain=1#L440-L444
