From: "RollingTom" <RollingTom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ovhcloud-cli:_upstream_supply-chain_compromise_of_v0.11.0?= =?utf-8?q?=E2=80=93v0.15.0,_update_to_0.16.0?=
Date: Mon, 19 Oct 2026 20:41:42 +0000
Message-ID: <576096.c6276864508@nixpkgs.nixlore.dev>
In-Reply-To: <576096@nixpkgs.nixlore.dev>
References: <576096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576096#issuecomment-6276864508
X-GitHub-Login: RollingTom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: only the **release assets** (prebuilt binaries + `checksums.txt`) of v0.13.0–v0.15.0 were replaced, not the source. Tags weren't moved and no malicious code was committed. See https://github.com/ovh/ovhcloud-cli/issues/300

nixpkgs builds from the tagged source with pinned hashes (0.15.0 pinned on 2026-09-16 in #564004), so Nix users are not affected. Only possible exposure: running `ovhcloud upgrade` during the window (not verified).
