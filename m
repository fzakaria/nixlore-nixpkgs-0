From: "Narendra S" <narendra.s1232@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.bass: 1.0-unstable-2021-02-18 -> 1.0-unstable-2023-12-17
Date: Mon, 27 Apr 2026 05:45:36 +0000
Message-ID: <513876.patch.4dc18b3075c2@nixpkgs.nixlore.dev>
In-Reply-To: <513876@nixpkgs.nixlore.dev>
References: <513876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513876/commits/4dc18b3075c2e7fc15ea43ebac4199e06ced16e5
X-GitHub-Login: TotalyEnglizLitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/bass.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/bass.nix b/pkgs/shells/fish/plugins/bass.nix
index 2749828cbafe..77b570cb1605 100644
--- a/pkgs/shells/fish/plugins/bass.nix
+++ b/pkgs/shells/fish/plugins/bass.nix
@@ -7,13 +7,13 @@
 
 buildFishPlugin {
   pname = "bass";
-  version = "1.0-unstable-2021-02-18";
+  version = "1.0-unstable-2023-12-17";
 
   src = fetchFromGitHub {
     owner = "edc";
     repo = "bass";
-    rev = "2fd3d2157d5271ca3575b13daec975ca4c10577a";
-    sha256 = "0mb01y1d0g8ilsr5m8a71j6xmqlyhf8w4xjf00wkk8k41cz3ypky";
+    rev = "79b62958ecf4e87334f24d6743e5766475bcf4d0";
+    hash = "sha256-3d/qL+hovNA4VMWZ0n1L+dSM1lcz7P5CQJyy+/8exTc=";
   };
 
   #buildFishplugin will only move the .fish files, but bass also relies on python
