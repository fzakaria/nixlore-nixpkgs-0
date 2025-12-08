From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Mon, 08 Dec 2025 00:25:58 +0000
Message-ID: <465614.rc2596738533@nixpkgs.nixlore.dev>
In-Reply-To: <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev> <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614#discussion_r2596738533
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri-taskbar/package.nix b/pkgs/by-name/ni/niri-taskbar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  gdk-pixbuf,
> +  atk,
> +  gtk3,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "niri-taskbar";
> +  version = "0.3.0+niri.25.08";

```suggestion
  version = "0.4.0+niri.25.11";
```
Upstream got updated since the PR was made
