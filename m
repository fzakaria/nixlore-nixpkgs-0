From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaossl: mark broken for lua 5.5
Date: Wed, 06 May 2026 00:34:26 +0000
Message-ID: <517070.c4384245165@nixpkgs.nixlore.dev>
In-Reply-To: <517070@nixpkgs.nixlore.dev>
References: <517070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517070#issuecomment-4384245165
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517070`
Commit: [`13c3731dc1c2446602f32d7d47106490a949ebfc`](https://github.com/NixOS/nixpkgs/commit/13c3731dc1c2446602f32d7d47106490a949ebfc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13c3731dc1c2446602f32d7d47106490a949ebfc..pull/517070/head))
Merge: [`6e776fd3e14b164245d3d1adf104e0fa05e9e708`](https://github.com/NixOS/nixpkgs/commit/6e776fd3e14b164245d3d1adf104e0fa05e9e708)

Logs: https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/25409439218

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev
- lua51Packages.http
- lua51Packages.luaossl
- luaPackages.http (lua52Packages.http)
- luaPackages.luaossl (lua52Packages.luaossl)
- lua53Packages.http
- lua53Packages.luaossl
- lua54Packages.http
- lua54Packages.luaossl
- lua55Packages.luaossl
- luajitPackages.http
- luajitPackages.luaossl

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev
- lua51Packages.http
- lua51Packages.luaossl
- luaPackages.http (lua52Packages.http)
- luaPackages.luaossl (lua52Packages.luaossl)
- lua53Packages.http
- lua53Packages.luaossl
- lua54Packages.http
- lua54Packages.luaossl
- lua55Packages.luaossl
- luajitPackages.http
- luajitPackages.luaossl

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

  :white_check_mark: 11 packages built:

- lua51Packages.http
- lua51Packages.luaossl
- luaPackages.http (lua52Packages.http)
- luaPackages.luaossl (lua52Packages.luaossl)
- lua53Packages.http
- lua53Packages.luaossl
- lua54Packages.http
- lua54Packages.luaossl
- lua55Packages.luaossl
- luajitPackages.http
- luajitPackages.luaossl

---

Error logs: `x86_64-darwin`

knot-resolver_5
<pre>[33-34/35] 🌔 unit - knot-resolver:unit.utils                                              0/30s
[33-35/35] 🌕 unit - knot-resolver:unit.utils                                              0/30s
33/35 unit - knot-resolver:unit.module                                     OK              0.44s
[34-35/35] 🌖 unit - knot-resolver:unit.utils                                              0/30s
34/35 unit - knot-resolver:unit.utils                                      OK              0.32s
[35/35] 🌗 unit - knot-resolver:unit.zonecut                                               0/30s
35/35 unit - knot-resolver:unit.zonecut                                    OK              0.24s

Summary of Failures:

13/35 postinstall+config - knot-resolver:config.daf_http           FAIL            1.83s   exit status 1
14/35 postinstall+config+skip_asan - knot-resolver:config.http.tls FAIL            1.56s   exit status 2
15/35 postinstall+config - knot-resolver:config.http.doh           FAIL            1.72s   exit status 1
18/35 postinstall+config - knot-resolver:config.policy             FAIL            0.74s   exit status 2

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-6613-2230714615/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

knot-resolver_6
<pre>[35-37/37] 🌕 postinstall+config - knot-resolver:config.hints                               4/30s
[35-37/37] 🌖 unit+skip_valgrind - knot-resolver:unit.ratelimiting-parallel                 0/30s
35/37 unit - knot-resolver:unit.ratelimiting                                OK              0.40s
[36-37/37] 🌗 unit+skip_valgrind - knot-resolver:unit.ratelimiting-parallel                 0/30s
36/37 unit+skip_valgrind - knot-resolver:unit.ratelimiting-parallel         OK              0.72s
[37/37] 🌘 postinstall+config - knot-resolver:config.hints                                  5/30s
37/37 postinstall+config - knot-resolver:config.hints                       OK              5.90s

Summary of Failures:

11/37 postinstall+config - knot-resolver:config.daf_http            FAIL            0.91s   exit status 1
13/37 postinstall+config - knot-resolver:config.http.doh            FAIL            0.55s   exit status 1
14/37 postinstall+config+skip_asan - knot-resolver:config.http.tls  FAIL            0.54s   exit status 2
16/37 postinstall+config - knot-resolver:config.policy              FAIL            0.45s   exit status 2

Ok:                30
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-6613-2230714616/knot-resolver-6.3.0/build/meson-logs/testlog.txt</pre>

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

  :white_check_mark: 11 packages built:

- lua51Packages.http
- lua51Packages.luaossl
- luaPackages.http (lua52Packages.http)
- luaPackages.luaossl (lua52Packages.luaossl)
- lua53Packages.http
- lua53Packages.luaossl
- lua54Packages.http
- lua54Packages.luaossl
- lua55Packages.luaossl
- luajitPackages.http
- luajitPackages.luaossl

---

Error logs: `aarch64-darwin`

knot-resolver_5
<pre>[33-35/35] 🌒 unit - knot-resolver:unit.utils                                              0/30s
33/35 unit - knot-resolver:unit.utils                                      OK              0.02s
[34-35/35] 🌓 unit - knot-resolver:unit.zonecut                                            0/30s
34/35 unit - knot-resolver:unit.zonecut                                    OK              0.02s
[35/35] 🌔 postinstall+config - knot-resolver:config.worker                                0/30s
[35/35] 🌕 postinstall+config - knot-resolver:config.worker                                0/30s
35/35 postinstall+config - knot-resolver:config.worker                     OK              0.44s

Summary of Failures:

12/35 postinstall+config - knot-resolver:config.daf_http           FAIL            0.29s   exit status 1
13/35 postinstall+config - knot-resolver:config.http.doh           FAIL            0.19s   exit status 1
14/35 postinstall+config+skip_asan - knot-resolver:config.http.tls FAIL            0.16s   exit status 2
16/35 postinstall+config - knot-resolver:config.policy             FAIL            0.10s   exit status 2

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-15114-441008306/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

knot-resolver_6
<pre>36/37 unit+skip_valgrind - knot-resolver:unit.ratelimiting-parallel         OK              0.32s
[37/37] 🌑 postinstall+config - knot-resolver:config.hints                                  1/30s
[37/37] 🌒 postinstall+config - knot-resolver:config.hints                                  1/30s
[37/37] 🌓 postinstall+config - knot-resolver:config.hints                                  2/30s
[37/37] 🌔 postinstall+config - knot-resolver:config.hints                                  3/30s
[37/37] 🌕 postinstall+config - knot-resolver:config.hints                                  4/30s
37/37 postinstall+config - knot-resolver:config.hints                       OK              5.60s

Summary of Failures:

11/37 postinstall+config - knot-resolver:config.daf_http            FAIL            0.11s   exit status 1
12/37 postinstall+config - knot-resolver:config.http.doh            FAIL            0.12s   exit status 1
13/37 postinstall+config+skip_asan - knot-resolver:config.http.tls  FAIL            0.11s   exit status 2
15/37 postinstall+config - knot-resolver:config.policy              FAIL            0.07s   exit status 2

Ok:                30
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-15114-441008307/knot-resolver-6.3.0/build/meson-logs/testlog.txt</pre>
