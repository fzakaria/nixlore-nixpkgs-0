From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixDependencies: use `override` only
Date: Thu, 04 Sep 2025 15:52:41 +0000
Message-ID: <439943.c3254384348@nixpkgs.nixlore.dev>
In-Reply-To: <439943@nixpkgs.nixlore.dev>
References: <439943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439943#issuecomment-3254384348
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this with my config: eval and build succeeded. Without this change eval fails due to the NIX_CFLAGS_COMPILE conflict with env.NIX_CFLAGS_COMPILE.
