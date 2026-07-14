From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_4: 3.4.9 -> 3.4.10
Date: Tue, 14 Jul 2026 20:51:19 +0000
Message-ID: <537061.c4973879229@nixpkgs.nixlore.dev>
In-Reply-To: <537061@nixpkgs.nixlore.dev>
References: <537061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537061#issuecomment-4973879229
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's not stated in their release notes, the Ruby upgrade from 3.4.9 to 3.4.10 includes vendored and bundled gem upgrades that handle the following security advisories:

| GHSA                | CVE            |
|---------------------|----------------|
| GHSA-q339-8rmv-2mhv | CVE-2026-41316 |
| GHSA-q2mw-fvj9-vvcw | CVE-2026-42245 |
| GHSA-vcgp-9326-pqcp | CVE-2026-42246 |
| GHSA-87pf-fpwv-p7m7 | CVE-2026-42256 |
| GHSA-hm49-wcqc-g2xg | CVE-2026-42257 |
| GHSA-75xq-5h9v-w6px | CVE-2026-42258 |
| GHSA-46q3-7gv7-qmgg | CVE-2026-47242 |
| GHSA-c4fp-cxrr-mj66 | CVE-2026-47241 |
| GHSA-8p34-64r3-mwg8 | CVE-2026-47240 |

Mainly through the `net-imap` and `erb` upgrades.

(This PR will need to be given the security label, and once merged, the corresponding backport.)
