From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.26.0 -> 3.27.1
Date: Fri, 19 Jun 2026 15:46:26 +0000
Message-ID: <532756.c4753003142@nixpkgs.nixlore.dev>
In-Reply-To: <532756@nixpkgs.nixlore.dev>
References: <532756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532756#issuecomment-4753003142
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional changelog link: https://github.com/FreeRDP/FreeRDP/releases/tag/3.27.0

This change handles:

 - GHSA-vx73-w5q6-7jqr / CVE-2026-55191
 - GHSA-3mmf-qh4f-frm6 / CVE-2026-55192
 - GHSA-7rp4-66mc-j9vx / CVE-2026-55193
 - GHSA-9gxm-3mf5-f5cx / CVE-2026-55194
 - GHSA-5c5v-f78v-h2f6 / CVE-2026-55648
 - GHSA-6xmj-pr98-cx4c / CVE-2026-55564
 - GHSA-c495-h83v-3prp / CVE-2026-55827

It looks like [in the past, "minor"-level version upgrades were backported](https://github.com/NixOS/nixpkgs/pulls?q=freerdp+in%3Atitle+backport+sort%3Aupdated-desc)

Can the backport label for 26.05 be added? (25.11 won't work since it's missing the 3.26.0 update.)
