From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.systemair: unpin pymodbus
Date: Tue, 14 Jul 2026 03:19:33 +0000
Message-ID: <541671.patch.9b2167221270@nixpkgs.nixlore.dev>
In-Reply-To: <541671@nixpkgs.nixlore.dev>
References: <541671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541671/commits/9b21672212706e874a3faa8a73dc83b9ee4beab9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/systemair/package.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/systemair/package.nix b/pkgs/servers/home-assistant/custom-components/systemair/package.nix
index e549e8d87c87..be387f0dd7aa 100644
--- a/pkgs/servers/home-assistant/custom-components/systemair/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/systemair/package.nix
@@ -19,6 +19,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-6JLcWBZU5YXgdcZUuCIs2KAJJJ8U7nawYwOgSjsNajc=";
   };
 
+  ignoreVersionRequirement = [
+    "pymodbus"
+  ];
+
   dependencies = [
     pymodbus
     async-timeout
