From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixtool: init at 0-unstable-2025-07-07
Date: Mon, 18 Aug 2025 13:32:10 +0000
Message-ID: <428699.rc2282407815@nixpkgs.nixlore.dev>
In-Reply-To: <428699.rc2282119274@nixpkgs.nixlore.dev>
References: <428699@nixpkgs.nixlore.dev> <428699.rc2282119274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428699#discussion_r2282407815
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixtool/package.nix b/pkgs/by-name/mi/mixtool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-RRoz5Kp/IGkUD6XVK70+k4L05rYqhkqh6LpopihyEd8=";
> +  };
> +
> +  vendorHash = "sha256-o9HNcq7XHXH/s6UthYADsktGh9NjgC1rVPbGP11Cfc0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

Yes, since it is intended in the Makefile, it would not hurt setting this `ldflag`.
