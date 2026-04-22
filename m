From: "rcoder" <rcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/netbird: exit node broken, when `clients.*.hardened = true;`
Date: Wed, 22 Apr 2026 19:05:01 +0000
Message-ID: <506156.c4299185432@nixpkgs.nixlore.dev>
In-Reply-To: <506156@nixpkgs.nixlore.dev>
References: <506156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506156#issuecomment-4299185432
X-GitHub-Login: rcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the `clients.default.hardened` setting appears to break internal Netbird DNS on unstable. Removing the flag fixed the issue.

My 25.11 systems can resolve VPN hosts just fine with `hardened = true`.
