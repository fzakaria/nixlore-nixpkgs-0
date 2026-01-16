From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knot-dns: 3.5.2 -> 3.5.3
Date: Fri, 16 Jan 2026 17:00:29 +0000
Message-ID: <480682.c3760963861@nixpkgs.nixlore.dev>
In-Reply-To: <480682@nixpkgs.nixlore.dev>
References: <480682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480682#issuecomment-3760963861
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480682`
Commit: [`1cbca60e46fc1798b21db260961ebc362dc86cd3`](https://github.com/NixOS/nixpkgs/commit/1cbca60e46fc1798b21db260961ebc362dc86cd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cbca60e46fc1798b21db260961ebc362dc86cd3..pull/480682/head))
Merge: [`20438282c7c451618682d6c5da8709b5b1c746a2`](https://github.com/NixOS/nixpkgs/commit/20438282c7c451618682d6c5da8709b5b1c746a2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21073396837

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python314Packages.libknot
- python314Packages.libknot.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python314Packages.libknot
- python314Packages.libknot.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev

  :white_check_mark: 9 packages built:

- knot-dns
- knot-dns.bin
- knot-dns.dev
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python314Packages.libknot
- python314Packages.libknot.dist

---

Error logs: `x86_64-darwin`

knot-resolver_5
<pre>[33-34/35] 🌒 knot-resolver:unit / unit.utils                                              0/30s
[33-35/35] 🌓 knot-resolver:unit / unit.utils                                              0/30s
33/35 knot-resolver:unit / unit.utils                                      OK              0.23s
[34-35/35] 🌔 knot-resolver:unit / unit.zonecut                                            0/30s
34/35 knot-resolver:unit / unit.module                                     OK              0.38s
[35/35] 🌕 knot-resolver:unit / unit.zonecut                                               0/30s
35/35 knot-resolver:unit / unit.zonecut                                    OK              0.29s

Summary of Failures:

13/35 knot-resolver:postinstall+config+skip_asan / config.http.tls FAIL            1.33s   exit status 2
14/35 knot-resolver:postinstall+config / config.daf_http           FAIL            2.14s   exit status 1
15/35 knot-resolver:postinstall+config / config.http.doh           FAIL            1.56s   exit status 1
18/35 knot-resolver:postinstall+config / config.policy             FAIL            0.62s   exit status 2

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-19407-210595719/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

knot-resolver_6
<pre>[35-37/37] 🌔 knot-resolver:postinstall+config / config.hints                               4/30s
[35-37/37] 🌕 knot-resolver:unit+skip_valgrind / unit.ratelimiting-parallel                 0/30s
35/37 knot-resolver:unit / unit.ratelimiting                                OK              0.39s
[36-37/37] 🌖 knot-resolver:unit+skip_valgrind / unit.ratelimiting-parallel                 0/30s
36/37 knot-resolver:postinstall+config / config.hints                       OK              5.91s
[37/37] 🌗 knot-resolver:unit+skip_valgrind / unit.ratelimiting-parallel                    0/30s
37/37 knot-resolver:unit+skip_valgrind / unit.ratelimiting-parallel         OK              0.99s

Summary of Failures:

11/37 knot-resolver:postinstall+config / config.daf_http            FAIL            0.84s   exit status 1
13/37 knot-resolver:postinstall+config / config.http.doh            FAIL            0.57s   exit status 1
14/37 knot-resolver:postinstall+config+skip_asan / config.http.tls  FAIL            0.57s   exit status 2
16/37 knot-resolver:postinstall+config / config.policy              FAIL            0.47s   exit status 2

Ok:                30
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-19407-210595720/knot-resolver-6.1.0/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev

  :white_check_mark: 9 packages built:

- knot-dns
- knot-dns.bin
- knot-dns.dev
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python314Packages.libknot
- python314Packages.libknot.dist

---

Error logs: `aarch64-darwin`

knot-resolver_5
<pre>[33-35/35] 🌓 knot-resolver:unit / unit.utils                                              0/30s
33/35 knot-resolver:unit / unit.utils                                      OK              0.03s
[34-35/35] 🌔 knot-resolver:unit / unit.zonecut                                            0/30s
34/35 knot-resolver:unit / unit.zonecut                                    OK              0.02s
[35/35] 🌕 knot-resolver:postinstall+config / config.worker                                0/30s
[35/35] 🌖 knot-resolver:postinstall+config / config.worker                                0/30s
35/35 knot-resolver:postinstall+config / config.worker                     OK              0.45s

Summary of Failures:

12/35 knot-resolver:postinstall+config / config.daf_http           FAIL            0.42s   exit status 1
13/35 knot-resolver:postinstall+config / config.http.doh           FAIL            0.45s   exit status 1
17/35 knot-resolver:postinstall+config+skip_asan / config.http.tls FAIL            0.48s   exit status 2
18/35 knot-resolver:postinstall+config / config.policy             FAIL            0.16s   exit status 2

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-6894-144195912/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

knot-resolver_6
<pre>[36-37/37] 🌑 knot-resolver:postinstall+config / config.hints                               1/30s
36/37 knot-resolver:unit+skip_valgrind / unit.ratelimiting-parallel         OK              0.45s
[37/37] 🌒 knot-resolver:postinstall+config / config.hints                                  1/30s
[37/37] 🌓 knot-resolver:postinstall+config / config.hints                                  2/30s
[37/37] 🌔 knot-resolver:postinstall+config / config.hints                                  3/30s
[37/37] 🌕 knot-resolver:postinstall+config / config.hints                                  4/30s
37/37 knot-resolver:postinstall+config / config.hints                       OK              5.60s

Summary of Failures:

11/37 knot-resolver:postinstall+config / config.daf_http            FAIL            0.14s   exit status 1
12/37 knot-resolver:postinstall+config / config.http.doh            FAIL            0.13s   exit status 1
13/37 knot-resolver:postinstall+config+skip_asan / config.http.tls  FAIL            0.12s   exit status 2
15/37 knot-resolver:postinstall+config / config.policy              FAIL            0.08s   exit status 2

Ok:                30
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-6894-144195913/knot-resolver-6.1.0/build/meson-logs/testlog.txt</pre>
