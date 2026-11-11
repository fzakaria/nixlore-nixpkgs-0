From: "SMC17" <SMC17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/crowdsec: add hub.updateOnStart for hermetic deploys
Date: Wed, 11 Nov 2026 22:37:36 +0000
Message-ID: <586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586947
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `services.crowdsec.hub.updateOnStart` (default `true`) so `crowdsec-setup` can skip `cscli hub update` on deployments without internet/DNS access at boot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586947
base-commit: 0dcd6a68247b89b0765866d839dcd7fb85914b35
