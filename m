From: "kittyandrew" <kittyandrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/grafana-to-ntfy: use new k8s receiver-test endpoint
Date: Wed, 06 May 2026 17:01:30 +0000
Message-ID: <517371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517371
X-GitHub-Login: kittyandrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grafana 13 removed `POST /api/alertmanager/.../receivers/test` (grafana/grafana#121692, returns 410), so `passthru.tests.grafana-to-ntfy` fails on master regardless of package version.

Verified locally on x86_64-linux against current master (Grafana 13.0.1) — all three subtests pass.

Justifies #517257.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517371
base-commit: ae0d06514f94fe61409dc5e98a67ec51d3d04b15
