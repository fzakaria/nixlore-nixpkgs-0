From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] opensmtpd: 7.6.0p1 -> 7.8.0p0
Date: Sat, 08 Nov 2025 17:21:00 +0000
Message-ID: <457614.c3506732605@nixpkgs.nixlore.dev>
In-Reply-To: <457614@nixpkgs.nixlore.dev>
References: <457614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457614#issuecomment-3506732605
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.8.0p0 "Removed support for world-writable mail spools", is that backportable? I see that this is the change to mitigate [CVE-2025-62875](https://www.wiz.io/vulnerability-database/cve/cve-2025-62875), so I suppose it would need to be marked as vulnerable if not.
