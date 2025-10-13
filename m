From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urh: 2.9.8-unstable-2025-07-31 -> 2.10.0
Date: Mon, 13 Oct 2025 12:35:00 +0000
Message-ID: <451661.patch.1bc23a8496be@nixpkgs.nixlore.dev>
In-Reply-To: <451661@nixpkgs.nixlore.dev>
References: <451661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451661/commits/1bc23a8496bedd8631bf6a8f4eefffc3bc34970b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 24996203f532..90e48c5f74ae 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "urh";
-  version = "2.9.8-unstable-2025-07-31";
+  version = "2.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
