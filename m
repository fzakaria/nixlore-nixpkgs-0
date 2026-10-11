From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] knot-dns: 3.5.8 -> 3.5.9
Date: Sun, 11 Oct 2026 14:16:07 +0000
Message-ID: <572072.r5483629650@nixpkgs.nixlore.dev>
In-Reply-To: <572072@nixpkgs.nixlore.dev>
References: <572072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572072#pullrequestreview-5483629650
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572072 --tests`
Commit: `b535781c23140a48ffc16ead06e845dee5b86ed0`

---
### `x86_64-linux`

  ✅ 4 tests built:

- knot-dns.tests.deps
- knot-dns.tests.prometheus-exporter (prometheus-knot-exporter.tests.knot)
- knot-dns.tests.knot
- knot-dns.tests.kea

  ✅ 7 packages built:

- knot-dns
- knot-resolver_5 (knot-dns.tests.knot-resolver_5)
- knot-resolver-manager_6 (knot-dns.tests.knot-resolver-manager_6)
- knot-resolver_6
- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
