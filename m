From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldns: 1.9.0 -> 1.9.2
Date: Thu, 11 Jun 2026 02:43:15 +0000
Message-ID: <530337.r4473263355@nixpkgs.nixlore.dev>
In-Reply-To: <530337@nixpkgs.nixlore.dev>
References: <530337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530337#pullrequestreview-4473263355
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes CVE-2026-10846. also see https://seclists.org/oss-sec/2026/q2/863

changelog: https://github.com/NLnetLabs/ldns/blob/1.9.1/Changelog
diff: https://github.com/NLnetLabs/ldns/compare/1.9.0...1.9.1

changelog and diff seem fine enough. built `ldns` and all direct dependents (`openssh`, `perlPackages.ZonemasterLDNS`, `freeswitch`, `strongswan`, `redwax-tool`, `libreswan`, `tlspool`, `dnsperf`) on x86_64-linux and aarch64-linux too.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
