From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z13ctl: init at 1.1.6
Date: Thu, 07 May 2026 06:49:04 +0000
Message-ID: <517531.rc3199427517@nixpkgs.nixlore.dev>
In-Reply-To: <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
References: <517531@nixpkgs.nixlore.dev> <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531#discussion_r3199427517
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-ftkcianIR36PNAoMOVuk4lUr7goWUcHhjyNseUraJU0=";
> +
> +  subPackages = [ "." ];
> +
> +  __structuredAttrs = true;
> +

```suggestion
  passthru.updateScript = nix-update-script { };
```

Maybe, use the autoupdating script
