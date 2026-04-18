From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sat, 18 Apr 2026 12:22:20 +0000
Message-ID: <511070.c4273632369@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4273632369
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(As in, I know they apply the patch, but do they also use GNU libiconv pervasively rather than the macOS one? I’m worried about the divergence from the standard macOS build environment – we could instead, say, patch Autoconf, which would make `autoreconfHook` do the right thing.)
