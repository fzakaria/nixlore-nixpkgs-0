From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314Packages.python-lsp-black: drop unused input
Date: Mon, 20 Jul 2026 05:50:27 +0000
Message-ID: <543713.patch.cd7de3a50e46@nixpkgs.nixlore.dev>
In-Reply-To: <543713@nixpkgs.nixlore.dev>
References: <543713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543713/commits/cd7de3a50e463917c554b8d86d3619c2ecd9cdc0
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-lsp-black/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
index 2f8356d7eeb1..573f400a4bd7 100644
--- a/pkgs/development/python-modules/python-lsp-black/default.nix
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -10,7 +10,6 @@
 
   # dependencies
   python-lsp-server,
-  tomli,
 
   # checks
   pytestCheckHook,
