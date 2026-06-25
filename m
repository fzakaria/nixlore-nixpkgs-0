From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camera-streamer: init at 0.4.2
Date: Thu, 25 Jun 2026 09:18:20 +0000
Message-ID: <533137.rc3473237940@nixpkgs.nixlore.dev>
In-Reply-To: <533137.patch.d83c2d821bed@nixpkgs.nixlore.dev>
References: <533137@nixpkgs.nixlore.dev> <533137.patch.d83c2d821bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533137#discussion_r3473237940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camera-streamer/package.nix b/pkgs/by-name/ca/camera-streamer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "0.4.2";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ayufan-research";
> +    repo = "camera-streamer";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
