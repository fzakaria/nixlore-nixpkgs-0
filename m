From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyglossary-gui: add cmd interface as well
Date: Fri, 24 Oct 2025 07:42:45 +0000
Message-ID: <455155.patch.baf3ae626d90@nixpkgs.nixlore.dev>
In-Reply-To: <455155@nixpkgs.nixlore.dev>
References: <455155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455155/commits/baf3ae626d9060b896ae1c39163da35eea7a0351
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyglossary-gui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pyglossary-gui/package.nix b/pkgs/by-name/py/pyglossary-gui/package.nix
index b9f68d286190..71b74f9cb113 100644
--- a/pkgs/by-name/py/pyglossary-gui/package.nix
+++ b/pkgs/by-name/py/pyglossary-gui/package.nix
@@ -5,5 +5,6 @@
 python3.pkgs.toPythonApplication (
   python3.pkgs.pyglossary.override {
     enableGui = true;
+    enableCmd = true;
   }
 )
