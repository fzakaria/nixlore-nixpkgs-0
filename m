From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Wed, 28 Jan 2026 15:47:33 +0000
Message-ID: <484748.c3812081553@nixpkgs.nixlore.dev>
In-Reply-To: <484748@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#issuecomment-3812081553
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #484748

compared base commit `8d2315e9` against head of PR commit `5424c770`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 484748 \
  --aggressively-check-fods true \
  --nixpkgs /home/jrestivo/dev/nixpkgs \
  --remote-builder jrestivo@100.104.74.94 \
  --remote-system aarch64-linux \
  --remote-build-jobs 2 \
  --build-jobs 2 \
  --eval-workers 1 \
  --false-positive \
  --verify-full-drvs \
  --save-location /srv/srcbot \
  --log-base-url https://nixos-arm.tail5ca7.ts.net/srcbot-srv/ \
  --remote-gc-threshold 180G \
  --remote-gc-keep-days 1
```
**Status**: 20/34 packages passed, 14 failed across 2 architectures

### x86_64-linux

Failed Packages (introduced by this PR) - 7 packages
| Package | Steps |
|---------|-------|
| ocamlPackages_latest.gendarme-csv | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-csv.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-csv.package.log) |
| ocamlPackages_latest.gendarme-ezjsonm | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-ezjsonm.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-ezjsonm.package.log) |
| ocamlPackages_latest.gendarme-toml | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-toml.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-toml.package.log) |
| ocamlPackages_latest.gendarme-yaml | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-yaml.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-yaml.package.log) |
| ocamlPackages_latest.gendarme-yojson | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-yojson.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-yojson.package.log) |
| ocamlPackages_latest.ppx_marshal | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_ppx_marshal.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_ppx_marshal.package.log) |
| ocamlPackages_latest.ppx_marshal_ext | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_ppx_marshal_ext.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_ppx_marshal_ext.package.log) |

10 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.nixpkgs-manual.package.log) |
| ocamlPackages.gendarme-csv | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-csv.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-csv.package.log) |
| ocamlPackages.gendarme-ezjsonm | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-ezjsonm.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-ezjsonm.package.log) |
| ocamlPackages.gendarme-json | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-json.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-json.package.log) |
| ocamlPackages.gendarme-toml | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-toml.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-toml.package.log) |
| ocamlPackages.gendarme-yaml | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-yaml.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-yaml.package.log) |
| ocamlPackages.gendarme-yojson | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-yojson.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_gendarme-yojson.package.log) |
| ocamlPackages.ppx_marshal | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_ppx_marshal.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_ppx_marshal.package.log) |
| ocamlPackages.ppx_marshal_ext | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_ppx_marshal_ext.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_ppx_marshal_ext.package.log) |
| ocamlPackages_latest.gendarme-json | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-json.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/x86_64-linux.ocamlPackages_latest_gendarme-json.package.log) |

### aarch64-linux

Failed Packages (introduced by this PR) - 7 packages
| Package | Steps |
|---------|-------|
| ocamlPackages_latest.gendarme-csv | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-csv.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-csv.package.log) |
| ocamlPackages_latest.gendarme-ezjsonm | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-ezjsonm.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-ezjsonm.package.log) |
| ocamlPackages_latest.gendarme-toml | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-toml.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-toml.package.log) |
| ocamlPackages_latest.gendarme-yaml | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-yaml.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-yaml.package.log) |
| ocamlPackages_latest.gendarme-yojson | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-yojson.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-yojson.package.log) |
| ocamlPackages_latest.ppx_marshal | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_ppx_marshal.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_ppx_marshal.package.log) |
| ocamlPackages_latest.ppx_marshal_ext | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_ppx_marshal_ext.src.log) · package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_ppx_marshal_ext.package.log) |

10 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.nixpkgs-manual.package.log) |
| ocamlPackages.gendarme-csv | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-csv.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-csv.package.log) |
| ocamlPackages.gendarme-ezjsonm | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-ezjsonm.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-ezjsonm.package.log) |
| ocamlPackages.gendarme-json | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-json.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-json.package.log) |
| ocamlPackages.gendarme-toml | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-toml.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-toml.package.log) |
| ocamlPackages.gendarme-yaml | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-yaml.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-yaml.package.log) |
| ocamlPackages.gendarme-yojson | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-yojson.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_gendarme-yojson.package.log) |
| ocamlPackages.ppx_marshal | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_ppx_marshal.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_ppx_marshal.package.log) |
| ocamlPackages.ppx_marshal_ext | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_ppx_marshal_ext.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_ppx_marshal_ext.package.log) |
| ocamlPackages_latest.gendarme-json | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-json.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484748_1/aarch64-linux.ocamlPackages_latest_gendarme-json.package.log) |
