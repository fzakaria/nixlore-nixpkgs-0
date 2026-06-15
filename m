From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.11] openssl_4_0: 4.0.0 -> 4.0.1; openssl_3: 3.0.20 -> 3.0.21
Date: Mon, 15 Jun 2026 07:12:12 +0000
Message-ID: <531910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531910
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of PR https://github.com/NixOS/nixpkgs/pull/530955

We have no openssl 3.5.x on NixOS 25.11, so that commit is skipped, which is why the auto-backport failed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531910
base-commit: 59a3a73997dbe038cc98d5a6c208ee72729ba918
