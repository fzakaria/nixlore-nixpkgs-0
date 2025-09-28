From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Sun, 28 Sep 2025 20:34:53 +0000
Message-ID: <445965.rc2386324783@nixpkgs.nixlore.dev>
In-Reply-To: <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2386324783
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irmago/package.nix b/pkgs/by-name/ir/irmago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-A9HGxrJjtFERKoKv6/mHuL5m5IX29xECt3Jlv5nry3k=";
> +
> +  subPackages = [ "irma" ];
> +
> +  # Skip failing tests for now
> +  checkFlags =

Is it really needed? Without these flags I've got:
```sh
irmago> Running phase: checkPhase
irmago> ?       github.com/privacybydesign/irmago/irma  [no test files]
irmago> checkPhase completed in 36 seconds
```
