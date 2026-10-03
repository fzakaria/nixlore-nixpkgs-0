From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 22:10:55 +0000
Message-ID: <566223.c5973986908@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5973986908
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, confirmed at 37f8b96b. I ran the old and the new `verify.sh` on four failures: a 503 and a 429 from a local server, a refused connection, and a host that doesn't resolve. The old script printed no reason under FAILED; the new one prints curl's error each time, e.g. `curl: (22) The requested URL returned error: 503`. The production driver, libXNVCtrl and open module derivations are the same as at 8e2b533d, so my approval still applies.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
