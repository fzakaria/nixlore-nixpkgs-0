From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dux Suite: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 16:35:52 +0000
Message-ID: <583093.c6636182979@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093#issuecomment-6636182979
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `dux-gop` and `dux-search` are failing to build on `aarch64-darwin`. We should probably address this by fixing the builds, or at least marking them as `meta.broken = stdenv.isDarwin` to avoid blocking the affected channels.
