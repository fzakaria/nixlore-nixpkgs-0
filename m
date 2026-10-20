From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: 1.12.1 -> 2.0.1
Date: Tue, 20 Oct 2026 05:47:44 +0000
Message-ID: <576250.patch.9ac7f918bac4@nixpkgs.nixlore.dev>
In-Reply-To: <576250@nixpkgs.nixlore.dev>
References: <576250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576250/commits/9ac7f918bac40b951ea197071990d6ad100c8189
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
index d07dd069070b..6622d2ce5c88 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "matrix-synapse-mjolnir-antispam";
-  version = "1.12.1";
+  version = "2.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "mjolnir";
     tag = "v${version}";
-    sha256 = "sha256-PWPtp1KVOBNH7lu99Yy3hmj8wGOZe+YKjPq/SyO7oLM=";
+    sha256 = "sha256-Rnb1/WIjx0bWOqQi6MZkDtS8G3uVPPjopkEc3+8GATA=";
   };
 
   sourceRoot = "${src.name}/synapse_antispam";
