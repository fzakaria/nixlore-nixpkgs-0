From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/zram: `zramSwap.memoryMax` accepts value max at 50% of memory
Date: Tue, 19 Aug 2025 18:42:13 +0000
Message-ID: <435031.c3201813946@nixpkgs.nixlore.dev>
In-Reply-To: <435031@nixpkgs.nixlore.dev>
References: <435031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435031#issuecomment-3201813946
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just deprecate this module in favour of the RFC 42‐compliant `services.zram-generator` that it is now a shim for.
