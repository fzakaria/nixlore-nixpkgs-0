From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Thu, 03 Dec 2026 04:25:11 +0000
Message-ID: <249092.c7367621775@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092#issuecomment-7367621775
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still wanted? Since 5dcbab6b7417 (2024-09) master has `system.tools.<name>.enable` for each of these tools, and in an x86_64-linux eval `system.build.nixos-rebuild = lib.mkForce …` (likewise `nixos-generate-config`) replaces the installed package; only a per-tool `package` option is missing.
