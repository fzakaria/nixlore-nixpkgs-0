From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.sensi: 2.2.3 -> 2.3.0
Date: Fri, 04 Dec 2026 03:45:21 +0000
Message-ID: <597325.patch.6f9ec6f05e5a@nixpkgs.nixlore.dev>
In-Reply-To: <597325@nixpkgs.nixlore.dev>
References: <597325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597325/commits/6f9ec6f05e5aafc3e32ba471b214b0867d3def0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/sensi/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/sensi/package.nix b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
index 00695967561a..2467df827cf0 100644
--- a/pkgs/servers/home-assistant/custom-components/sensi/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "iprak";
   domain = "sensi";
-  version = "2.2.3";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-lxZWbXCcJXE/jMxrFNU3qcPnRYxlt1dLPwW1WBToRYc=";
+    hash = "sha256-PQR77JeUCV5VsZ4gSt3rUv7Lmk3P+Q0sSwfUSr75X/s=";
   };
 
   postPatch = ''
