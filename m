From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixops_unstablePlugins.nixops-vbox: fix pname
Date: Thu, 03 Dec 2026 09:13:13 +0000
Message-ID: <597004.patch.785880e3b63b@nixpkgs.nixlore.dev>
In-Reply-To: <597004@nixpkgs.nixlore.dev>
References: <597004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597004/commits/785880e3b63b605ba69bc92b0d87862eb069c4c4
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/plugins/nixops-vbox.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nixops/plugins/nixops-vbox.nix b/pkgs/applications/networking/cluster/nixops/plugins/nixops-vbox.nix
index 01f37cf585e1..8c83f5b2d43e 100644
--- a/pkgs/applications/networking/cluster/nixops/plugins/nixops-vbox.nix
+++ b/pkgs/applications/networking/cluster/nixops/plugins/nixops-vbox.nix
@@ -8,7 +8,7 @@
 }:
 
 buildPythonPackage {
-  pname = "nixops-vbox";
+  pname = "nixopsvbox";
   version = "1.0.0-unstable-2023-08-10";
   pyproject = true;
 
