From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Tue, 22 Jul 2025 13:00:08 +0000
Message-ID: <427422.rc2222459160@nixpkgs.nixlore.dev>
In-Reply-To: <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
References: <427422@nixpkgs.nixlore.dev> <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427422#discussion_r2222459160
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    perl
> +    bash
> +    musl
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    rust-jemalloc-sys

```suggestion
    rust-jemalloc-sys # transitive dependency via the hayabusa-evtx crate
```
