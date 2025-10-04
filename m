From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Sat, 04 Oct 2025 01:25:55 +0000
Message-ID: <440033.rc2403646593@nixpkgs.nixlore.dev>
In-Reply-To: <440033.r3301416803@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.r3301416803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2403646593
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-exporter/package.nix b/pkgs/by-name/qb/qbittorrent-exporter/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGo125Module,
> +  nix-update-script,
> +}:
> +buildGo125Module rec {

```suggestion
buildGo125Module (finalAttrs: {
```
`finalAttrs` is a better pattern than `rec`: https://github.com/NixOS/nixpkgs/issues/315337
