From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Sat, 03 Oct 2026 18:18:38 +0000
Message-ID: <563730.rc4174295067@nixpkgs.nixlore.dev>
In-Reply-To: <563730.patch.e9663c4d512d@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.patch.e9663c4d512d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4174295067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    zig
> +    pkg-config
> +    wayland-scanner
> +  ];
> +
> +  buildInputs = [
> +    wayland-scanner

```suggestion
```
