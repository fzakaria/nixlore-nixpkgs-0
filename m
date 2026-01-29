From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] netbox_4_4: fix passthru tests
Date: Thu, 29 Jan 2026 18:56:46 +0000
Message-ID: <485109.patch.0a8e6740af9f@nixpkgs.nixlore.dev>
In-Reply-To: <485109@nixpkgs.nixlore.dev>
References: <485109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485109/commits/0a8e6740af9f2e2ee006577915f31ec4cf8ef64e
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbox_4_4/package.nix b/pkgs/by-name/ne/netbox_4_4/package.nix
index 1d81e03f7af7..80abaa7093f8 100644
--- a/pkgs/by-name/ne/netbox_4_4/package.nix
+++ b/pkgs/by-name/ne/netbox_4_4/package.nix
@@ -111,7 +111,7 @@ py.pkgs.buildPythonApplication rec {
     pythonPath = py.pkgs.makePythonPath dependencies;
     inherit (py.pkgs) gunicorn;
     tests = {
-      netbox = nixosTests.netbox_4_3;
+      netbox = nixosTests.netbox_4_4;
       inherit (nixosTests) netbox-upgrade;
     };
     updateScript = nix-update-script { };
