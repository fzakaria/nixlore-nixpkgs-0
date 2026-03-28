From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pomo: init at 1.2.1
Date: Sat, 28 Mar 2026 05:16:53 +0000
Message-ID: <504259.rc3004223642@nixpkgs.nixlore.dev>
In-Reply-To: <504259.r4024894331@nixpkgs.nixlore.dev>
References: <504259@nixpkgs.nixlore.dev> <504259.r4024894331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504259#discussion_r3004223642
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomo/package.nix b/pkgs/by-name/po/pomo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-gQ7bHQGaQPujpOwVdcwKgiYQjUECi/Pjt5LKwa1v1J8="; # fill in
> +  };
> +
> +  vendorHash = "sha256-kbTYq4Xc86bcmNMhInq1rwYTbGRmu2TEXT2e7bqT5YY="; # fill in from `nix-build -A pomo`
> +
> +  # tests are fast; keep them unless they fail in CI
> +  # doCheck = false;

are they supposed to fail? just remove that comment
