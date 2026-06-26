From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkcut: 2.1.7 -> 2.1.8
Date: Fri, 26 Jun 2026 21:07:03 +0000
Message-ID: <535816.patch.0b23b68f6b17@nixpkgs.nixlore.dev>
In-Reply-To: <535816@nixpkgs.nixlore.dev>
References: <535816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535816/commits/0b23b68f6b17c77d1f45898a4266403c7cdc933b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inkcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
index 7340d8c04da5..1a4adc766c1a 100644
--- a/pkgs/by-name/in/inkcut/package.nix
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "inkcut";
-  version = "2.1.7";
+  version = "2.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inkcut";
     repo = "inkcut";
     tag = "v${version}";
-    hash = "sha256-inB3yR4ykepN5rYzyPlXW/J/HuSxGs6EDhshpa7n7o8=";
+    hash = "sha256-1HKojkXjM+Q2UGXKhEoQTXXGkaHbhBsljJuFBmwjmsc=";
   };
 
   postPatch = ''
