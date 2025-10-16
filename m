From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.lerobot: skip test that was silently failing (require internet access)
Date: Thu, 16 Oct 2025 12:02:27 +0000
Message-ID: <452567.patch.c98a6d2187c5@nixpkgs.nixlore.dev>
In-Reply-To: <452567@nixpkgs.nixlore.dev>
References: <452567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452567/commits/c98a6d2187c51e8e2561cb1c41a814130bca2c6d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lerobot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 2dbf6c1196ce..c7622536b604 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -113,6 +113,7 @@ buildPythonPackage rec {
     "test_backward_compatibility"
     "test_dataset_initialization"
     "test_factory"
+    "test_from_pretrained_nonexistent_path"
     "test_policy_defaults"
     "test_save_and_load_pretrained"
 
