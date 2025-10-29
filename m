From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/services.openvpn: add package option"
Date: Wed, 29 Oct 2025 14:16:36 +0000
Message-ID: <456733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456733
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#354301.

It fails to evaluate due to undefined variable `openvpn` in `environments.systemPackage`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456733
base-commit: 2d5a7306d86d4ebfba8b65515260523353745c45
