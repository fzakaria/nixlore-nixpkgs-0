From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.2 -> 2.4.3
Date: Thu, 20 Nov 2025 04:07:54 +0000
Message-ID: <461294.rc2544262235@nixpkgs.nixlore.dev>
In-Reply-To: <461294.rc2542586417@nixpkgs.nixlore.dev>
References: <461294@nixpkgs.nixlore.dev> <461294.rc2542586417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461294#discussion_r2544262235
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -1,47 +1,30 @@
> [...]
> -
> -  env = {
> -    OPENSSL_NO_VENDOR = 1;
> -  };
> -
> -  cargoHash = service-cargo-hash;
> -}
> +  # tests are broken

After further investigation, I finally made the tests work. The tests calls another binary as a client, so I have to build it in advance.
