From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Wed, 12 Nov 2025 09:10:43 +0000
Message-ID: <454437.rc2517506573@nixpkgs.nixlore.dev>
In-Reply-To: <454437.rc2511434103@nixpkgs.nixlore.dev>
References: <454437@nixpkgs.nixlore.dev> <454437.rc2511434103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454437#discussion_r2517506573
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix

Not entirely sure why it was closed. Can you help me understand. In any case, I verified that it does fix the build for riscv. So i will just guard the patch with `buildSystem != crossSystem` to make sure it won't influence native builds, just in case my patch is not entirely accurate.
