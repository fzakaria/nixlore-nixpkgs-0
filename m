From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightway: 0-unstable-2025-09-04 -> 0-unstable-2025-09-19
Date: Sat, 20 Sep 2025 14:53:33 +0000
Message-ID: <443524.rc2365668838@nixpkgs.nixlore.dev>
In-Reply-To: <443524@nixpkgs.nixlore.dev>
References: <443524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443524#discussion_r2365668838
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightway/0001-Rewrite-let-chains-for-Rust-1.86.patch b/pkgs/by-name/li/lightway/0001-Rewrite-let-chains-for-Rust-1.86.patch
> @@ -0,0 +1,226 @@
> +From 1d32511ac1da9a8d92299a26bf519952c6bf2b7f Mon Sep 17 00:00:00 2001

We normally don't conditionally apply patches if it's not absolutely necessary.

In this case, it's not - master already has a recent enough rustc.

Please update this PR to include everything except the patch, and once merged, create a separate manual backport PR, unconditionally applying this patch.
