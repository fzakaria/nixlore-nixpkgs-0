From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.fetchDeps: fix zig 0.16.0 builds
Date: Thu, 23 Jul 2026 16:36:00 +0000
Message-ID: <544920.c5060932476@nixpkgs.nixlore.dev>
In-Reply-To: <544920@nixpkgs.nixlore.dev>
References: <544920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544920#issuecomment-5060932476
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or do you think, we should work around this on a package level as it only affects packages that use `zig.fetchDeps` and `zig_0_16` as to not bloat up the fetcher code?
