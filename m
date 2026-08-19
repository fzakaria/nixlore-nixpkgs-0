From: "stefan-dankert-ch" <stefan-dankert-ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yaookctl - dependency 'minio' missing
Date: Wed, 19 Aug 2026 19:33:50 +0000
Message-ID: <554432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554432
X-GitHub-Login: stefan-dankert-ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/8c91a71d13451abc40eb9dae8910f972f979852f/pkgs/by-name/ya/yaookctl/package.nix#L23

`yaookctl` requires minio in version 7.2.20 (https://gitlab.com/yaook/yaookctl/-/blob/devel/setup.py?ref_type=heads#L32). This is missing in this package causing errors using yaookctl with nix-run.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554432
