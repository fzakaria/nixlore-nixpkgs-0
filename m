From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/firefox: fix build
Date: Wed, 09 Dec 2026 12:19:14 +0000
Message-ID: <599801.patch.4d1fb9c14199@nixpkgs.nixlore.dev>
In-Reply-To: <599801@nixpkgs.nixlore.dev>
References: <599801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599801/commits/4d1fb9c14199525b847e5febdd4ab5f6246e9c7e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firefox.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 9ae1e02475e6..33d406567984 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -62,6 +62,7 @@
     in
     ''
       from contextlib import contextmanager
+      from datetime import timedelta
 
 
       @contextmanager
