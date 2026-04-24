From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Fri, 24 Apr 2026 09:06:07 +0000
Message-ID: <512735.rc3136625106@nixpkgs.nixlore.dev>
In-Reply-To: <512735.rc3131585992@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.rc3131585992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3136625106
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
> @@ -0,0 +1,416 @@
> +import functools

I separated the changes into separate commits as requested.
