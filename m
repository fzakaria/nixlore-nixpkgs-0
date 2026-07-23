From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Thu, 23 Jul 2026 21:49:53 +0000
Message-ID: <536032.c5063883160@nixpkgs.nixlore.dev>
In-Reply-To: <536032@nixpkgs.nixlore.dev>
References: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032#issuecomment-5063883160
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade should handle the following security issues:

| CVE            | Fixed in         |
|----------------|------------------|
| CVE-2026-10723 | 9.20.26, 9.21.24 |
| CVE-2026-10822 | 9.20.26, 9.21.24 |
| CVE-2026-11331 | 9.20.26, 9.21.24 |
| CVE-2026-11605 | 9.20.26, 9.21.24 |
| CVE-2026-11622 | 9.20.26, 9.21.24 |
| CVE-2026-11721 | 9.20.26, 9.21.24 |
| CVE-2026-12617 | 9.20.26          |
| CVE-2026-13204 | 9.20.26, 9.21.24 |
| CVE-2026-13321 | 9.20.26, 9.21.24 |

See also: https://seclists.org/oss-sec/2026/q3/208
