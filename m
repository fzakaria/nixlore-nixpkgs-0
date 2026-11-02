From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: 2.0.1 -> 2.0.2
Date: Mon, 02 Nov 2026 03:27:04 +0000
Message-ID: <582074.patch.387ef5b65fde@nixpkgs.nixlore.dev>
In-Reply-To: <582074@nixpkgs.nixlore.dev>
References: <582074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582074/commits/387ef5b65fde1fa8ff5219b95f911328b69bbbb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
index 6622d2ce5c88..f537ecb1e6dc 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/mjolnir-antispam.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "matrix-synapse-mjolnir-antispam";
-  version = "2.0.1";
+  version = "2.0.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "mjolnir";
     tag = "v${version}";
-    sha256 = "sha256-Rnb1/WIjx0bWOqQi6MZkDtS8G3uVPPjopkEc3+8GATA=";
+    sha256 = "sha256-vn2/j8RfIK+K3ieWTuauN9Tnaw5FDs9h7PkDSD0E2b4=";
   };
 
   sourceRoot = "${src.name}/synapse_antispam";
