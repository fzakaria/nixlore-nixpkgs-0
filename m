From: "eli n chokeir" <ltpie12345+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.22.1 -> 0.31.0
Date: Thu, 08 Jan 2026 19:00:50 +0000
Message-ID: <478163.patch.360b3b7c0f17@nixpkgs.nixlore.dev>
In-Reply-To: <478163@nixpkgs.nixlore.dev>
References: <478163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478163/commits/360b3b7c0f17446be2a5a418008fb536a6fa89b0
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/charmbracelet/crush/releases/tag/v0.31.0
---
 pkgs/by-name/cr/crush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 229bdc49983b..376a80cd76ca 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "crush";
-  version = "0.22.1";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WwakKR+JdlidfxXnKmAPVMxRs/TfNPOg43vQ9HrEqFY=";
+    hash = "sha256-OhZIUKddDCpztl/hqrdzQNZC1327VofdN8CttwAdTrc=";
   };
 
-  vendorHash = "sha256-9WROtIp4Tt+9w+L+frLawwoyMCjuk41VIGYEi5oSHDk=";
+  vendorHash = "sha256-/A7XsZRlK3pCPmXYm6dbyE8QFKXs9Yorks2x+cIbLwM=";
 
   ldflags = [
     "-s"
