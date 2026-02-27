From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: drop texinfo dependency
Date: Fri, 27 Feb 2026 06:52:12 +0000
Message-ID: <494612.c3971159174@nixpkgs.nixlore.dev>
In-Reply-To: <494612@nixpkgs.nixlore.dev>
References: <494612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494612#issuecomment-3971159174
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494612`
Commit: [`c27564da35ff3e09fa15cb36d52f3f5ce6ae67f2`](https://github.com/NixOS/nixpkgs/commit/c27564da35ff3e09fa15cb36d52f3f5ce6ae67f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c27564da35ff3e09fa15cb36d52f3f5ce6ae67f2..pull/494612/head))
Merge: [`25f5a12d5eae112f4f7c45d00d3eee0eaba01540`](https://github.com/NixOS/nixpkgs/commit/25f5a12d5eae112f4f7c45d00d3eee0eaba01540)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/22475921380

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chrony
- chrony.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chrony
- chrony.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- chrony
- chrony.man

---

Error logs: `x86_64-darwin`

chrony
<pre>Testing ntp_auth                       PASS
Testing ntp_core                       PASS
Testing ntp_ext                        PASS
Testing ntp_sources                    PASS
Testing nts_ke_client                  PASS
Testing nts_ke_server                  PASS
Testing nts_ntp_auth                   PASS
Testing nts_ntp_client                 PASS
Testing nts_ntp_server                 PASS
Testing quantiles                      PASS
Testing regress                        PASS
Testing samplefilt                     PASS
Testing siv                            PASS
Testing smooth                         PASS
Testing socket                         FAIL (on line 82)
Testing sources                        PASS
Testing util                           PASS
make[1]: *** [Makefile:29: check] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6248-3192317237/chrony-4.8/test/unit&#x27;
make: *** [Makefile:122: check] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- chrony
- chrony.man

---

Error logs: `aarch64-darwin`

chrony
<pre>Testing ntp_auth                       PASS
Testing ntp_core                       PASS
Testing ntp_ext                        PASS
Testing ntp_sources                    PASS
Testing nts_ke_client                  PASS
Testing nts_ke_server                  PASS
Testing nts_ntp_auth                   PASS
Testing nts_ntp_client                 PASS
Testing nts_ntp_server                 PASS
Testing quantiles                      PASS
Testing regress                        PASS
Testing samplefilt                     PASS
Testing siv                            PASS
Testing smooth                         PASS
Testing socket                         FAIL (on line 82)
Testing sources                        PASS
Testing util                           PASS
make[1]: *** [Makefile:29: check] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4493-3082573645/chrony-4.8/test/unit&#x27;
make: *** [Makefile:122: check] Error 2</pre>
