From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Sun, 14 Dec 2025 07:45:41 +0000
Message-ID: <470643.rc2616807796@nixpkgs.nixlore.dev>
In-Reply-To: <470643.rc2616799219@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev> <470643.rc2616799219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#discussion_r2616807796
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh

I think it's clobbered at line 134 as `urls="$urls2"`.
