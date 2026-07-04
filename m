From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldfinder: init at 0.0.2
Date: Sat, 04 Jul 2026 23:39:58 +0000
Message-ID: <538360.rc3524009594@nixpkgs.nixlore.dev>
In-Reply-To: <538360.patch.060e9bd242e9@nixpkgs.nixlore.dev>
References: <538360@nixpkgs.nixlore.dev> <538360.patch.060e9bd242e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538360#discussion_r3524009594
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldfinder/package.nix b/pkgs/by-name/tl/tldfinder/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-lY9AouIIj2OFBRLeaE/8KdF2siiBTuD8ieWdPZVNI9I=";
> +
> +  ldflags = [ "-s" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

can you add `versionCheckHook`?
