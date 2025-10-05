From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.zdaemon: mark as broken
Date: Sun, 05 Oct 2025 15:07:50 +0000
Message-ID: <448878.patch.9e225e754e4b@nixpkgs.nixlore.dev>
In-Reply-To: <448878@nixpkgs.nixlore.dev>
References: <448878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448878/commits/9e225e754e4bb5d93cc59f57c98a9187c831989e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zdaemon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/zdaemon/default.nix b/pkgs/development/python-modules/zdaemon/default.nix
index 5501429c8367..0fbf5b4607ff 100644
--- a/pkgs/development/python-modules/zdaemon/default.nix
+++ b/pkgs/development/python-modules/zdaemon/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/zopefoundation/zdaemon/blob/${version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
+    broken = true;
   };
 }
