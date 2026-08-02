From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: 1.11.8 -> 1.12.1
Date: Sun, 02 Aug 2026 19:03:55 +0000
Message-ID: <542017.c5159879285@nixpkgs.nixlore.dev>
In-Reply-To: <542017@nixpkgs.nixlore.dev>
References: <542017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542017#issuecomment-5159879285
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintenance releases of Angie and its commercial version Angie PRO — 1.12.1 — have been published. They fix three vulnerabilities whose corrections were ported from nginx 1.31.3.

> Two vulnerabilities involve configurations with unnamed capture variables and non-cacheable variables of the [map](https://en.angie.software/angie/docs/configuration/modules/http/http_map/#id1) directive. They could cause worker process memory corruption, crashes, or exposure of arbitrary bytes from worker process memory ([CVE-2026-42533](https://nvd.nist.gov/vuln/detail/CVE-2026-42533) and [CVE-2026-60005](https://nvd.nist.gov/vuln/detail/CVE-2026-60005)). Another vulnerability affects the [SSI](https://en.angie.software/angie/docs/configuration/modules/http/http_ssi/#http-ssi) module with unbuffered proxying and could cause worker process memory corruption or a crash ([CVE-2026-56434](https://nvd.nist.gov/vuln/detail/CVE-2026-56434)).


Source: https://en.angie.software/news/releases/angie-1-12-1/

---

Not a user of this package. So it doesn't need to be kept around for me.
