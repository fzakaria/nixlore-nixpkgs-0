From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bodymiscale: 2026.11.2 -> 2026.12.0
Date: Fri, 27 Nov 2026 07:07:59 +0000
Message-ID: <593993.patch.b04fe27c03ee@nixpkgs.nixlore.dev>
In-Reply-To: <593993@nixpkgs.nixlore.dev>
References: <593993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593993/commits/b04fe27c03ee02ffed7dec31896d4abe107fe4c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/bodymiscale/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
index 2ef551b18c9e..04537dab7097 100644
--- a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "dckiller51";
   domain = "bodymiscale";
-  version = "2026.11.2";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = version;
-    hash = "sha256-rELOMOt0G1SCwIsP6RPYoPUjL+rMHH+D87emOpx39L0=";
+    hash = "sha256-2pvH9d+AglpAq5EQzkOQLePbQjqtI8jcSf/EbAS7k0A=";
   };
 
   dependencies = [
