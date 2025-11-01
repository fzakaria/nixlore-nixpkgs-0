From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi: firmware load issues; wifi interface not appearing in nmcli
Date: Sat, 01 Nov 2025 18:07:14 +0000
Message-ID: <454246.c3476634766@nixpkgs.nixlore.dev>
In-Reply-To: <454246@nixpkgs.nixlore.dev>
References: <454246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454246#issuecomment-3476634766
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced a similar Wi-Fi problem with my `Intel(R) Wireless-AC 9260` adapter.
This issue began, at least, after updating `linux-firmware` from [20251011 to 20251021](https://github.com/NixOS/nixpkgs/commit/846475fdddf617ba9b5ae256bd2e8608d0b42a91).
Since downgrading to the `20251011`, the problem has not reappeared so far.

I haven't been able to pinpoint the root cause myself.
While the commits at https://gitlab.com/kernel-firmware/linux-firmware/-/compare/20251011...20251021 include iwlwifi changes, I could not find a direct commit for my firmware: `iwlwifi-9260-th-b0-jf-b0-46.ucode`.

---

=> The issue recurred.
