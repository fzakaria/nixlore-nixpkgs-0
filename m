From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Mon, 29 Sep 2025 07:12:05 +0000
Message-ID: <445965.rc2386928107@nixpkgs.nixlore.dev>
In-Reply-To: <445965.rc2386324783@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.rc2386324783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2386928107
X-GitHub-Login: jorritvanderheide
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

Hmm that's weird. It is the same for me now, but when I tried to build it locally before I had to skip those checks to pass the checkPhase. I will remove it since it seems not necessary.
