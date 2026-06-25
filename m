From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camera-streamer: init at 0.4.2
Date: Thu, 25 Jun 2026 09:18:42 +0000
Message-ID: <533137.rc3473240410@nixpkgs.nixlore.dev>
In-Reply-To: <533137.patch.d83c2d821bed@nixpkgs.nixlore.dev>
References: <533137@nixpkgs.nixlore.dev> <533137.patch.d83c2d821bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533137#discussion_r3473240410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camera-streamer/package.nix b/pkgs/by-name/ca/camera-streamer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    openssl
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  makeFlags = [
> +    "GIT_VERSION=${src.rev}"
> +    "GIT_REVISION=${src.rev}"

```suggestion
    "GIT_VERSION=${src.tag}"
    "GIT_REVISION=${src.rev}"
```
