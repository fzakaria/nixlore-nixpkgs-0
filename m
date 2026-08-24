From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Mon, 24 Aug 2026 17:45:09 +0000
Message-ID: <488785.rc3846006896@nixpkgs.nixlore.dev>
In-Reply-To: <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3846006896
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "surge-downloader";
> +    repo = "surge";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-6ISP7S5rcsjFQxXQGnqZ4jWgjNk98/npy7Z0pobIB98=";
> +  };
> +
> +  vendorHash = "sha256-IGVt/HanZHglYSZ8WASrzqvTZZtK/bJpJzXNVqSqUfE=";
> +

```
  ldflags = [
    "-s"
    "-X github.com/SurgeDM/Surge/cmd.Version=${finalAttrs.version}"
  ];
```
