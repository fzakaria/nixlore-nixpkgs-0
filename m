From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Sun, 01 Mar 2026 04:01:09 +0000
Message-ID: <492249.rc2868376265@nixpkgs.nixlore.dev>
In-Reply-To: <492249.patch.6a59f2c189c2@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev> <492249.patch.6a59f2c189c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#discussion_r2868376265
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-3kDU3pbcz+2cd36/bcbdU/IXTAeJosBZ+syUQqO2bls=";
> +
> +  doCheck = false; # tests require external 'codex' binary unavailable in sandbox
> +
> +  prePatch = ''
> +    cp -r workspace cmd/picoclaw/workspace

This is not right. Please look at Picoclaw's Makefile.
