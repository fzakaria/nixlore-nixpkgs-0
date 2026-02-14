From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray-exporter: init at 0.1.9
Date: Sat, 14 Feb 2026 14:23:58 +0000
Message-ID: <478936.rc2807538041@nixpkgs.nixlore.dev>
In-Reply-To: <478936.patch.f6d0e691e5b6@nixpkgs.nixlore.dev>
References: <478936@nixpkgs.nixlore.dev> <478936.patch.f6d0e691e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478936#discussion_r2807538041
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-xray-exporter/package.nix b/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
