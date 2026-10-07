From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.sensi: 2.2.0 -> 2.2.1
Date: Wed, 07 Oct 2026 17:37:42 +0000
Message-ID: <571441.patch.58f9faace8a1@nixpkgs.nixlore.dev>
In-Reply-To: <571441@nixpkgs.nixlore.dev>
References: <571441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571441/commits/58f9faace8a14606a8770c2a2087bb18cf8f9a32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/sensi/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/sensi/package.nix b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
index c2fc8581f799..8548ea2bbbe3 100644
--- a/pkgs/servers/home-assistant/custom-components/sensi/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "iprak";
   domain = "sensi";
-  version = "2.2.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-n9KjZDWyuucNdvPVl34gfye4LrqyasOMiO6M+5Vh4Kw=";
+    hash = "sha256-RvSj2a2vjdLUCzCjl2xK4gfn8IqJkPCnmCFaMDd16V8=";
   };
 
   postPatch = ''
