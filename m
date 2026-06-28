From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Sun, 28 Jun 2026 00:08:53 +0000
Message-ID: <528345.rc3487039760@nixpkgs.nixlore.dev>
In-Reply-To: <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3487039760
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Hydr8gon";
> +    repo = "3Beans";
> +    rev = "83a0896d0ae3a18d2ace93d41f91e6b8cb46bea3";
> +    sha256 = "sha256-HUXJt/HulLYsgaK3AlpRpJy1Wsgtgoffr5LqJLun4sg=";

```suggestion
    hash = "sha256-HUXJt/HulLYsgaK3AlpRpJy1Wsgtgoffr5LqJLun4sg=";
```
