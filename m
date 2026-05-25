From: "MegaManSec" <MegaManSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Mon, 25 May 2026 13:21:53 +0000
Message-ID: <471466.c4534598592@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-4534598592
X-GitHub-Login: MegaManSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll get the bugs fixed soon-ish.

Just FYI for NixOS, it seems reasonable to me that by default, it should be using the `-l` flag, in order not to display severity = informational findings. Those are currently only related to the recent CVEs in nginx, but that may change in the future.
