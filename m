From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file-preview-daemon: init at 0.1.0
Date: Sun, 15 Feb 2026 09:18:29 +0000
Message-ID: <490579.rc2808882804@nixpkgs.nixlore.dev>
In-Reply-To: <490579.patch.4928037a6cd1@nixpkgs.nixlore.dev>
References: <490579@nixpkgs.nixlore.dev> <490579.patch.4928037a6cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490579#discussion_r2808882804
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/file-preview-daemon/package.nix b/pkgs/by-name/fi/file-preview-daemon/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +, gtk4-layer-shell
> +, wl-clipboard
> +, hyprland
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "file-preview-daemon";
> +  version = "0.1.0";

```suggestion
  version = "0-unstable-2026-02-15";
```
