From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-glancer: init at 0.3.0
Date: Sun, 23 Aug 2026 02:13:22 +0000
Message-ID: <555434.rc3837509053@nixpkgs.nixlore.dev>
In-Reply-To: <555434.rc3836782374@nixpkgs.nixlore.dev>
References: <555434@nixpkgs.nixlore.dev> <555434.rc3836782374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555434#discussion_r3837509053
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-glancer/package.nix b/pkgs/by-name/ru/rust-glancer/package.nix

By default, a list of licenses is treated as "all these licenses together" (treated as *and*).  The [repo](https://github.com/rust-glancer/rust-glancer#license) says *either* license can be used, so we need `lib.licenses.OR`.
