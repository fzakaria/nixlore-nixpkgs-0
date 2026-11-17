From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-errorlint: 1.9.0 -> 1.9.1
Date: Tue, 17 Nov 2026 08:55:25 +0000
Message-ID: <589405.patch.c32d1b57c914@nixpkgs.nixlore.dev>
In-Reply-To: <589405@nixpkgs.nixlore.dev>
References: <589405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589405/commits/c32d1b57c914a9ab403901ea470a56af31404b8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-errorlint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-errorlint/package.nix b/pkgs/by-name/go/go-errorlint/package.nix
index 13f35758f284..d8e7cc8a6981 100644
--- a/pkgs/by-name/go/go-errorlint/package.nix
+++ b/pkgs/by-name/go/go-errorlint/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-errorlint";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromCodeberg {
     owner = "polyfloyd";
     repo = "go-errorlint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-79hbXvLnlry2j1mmeHoEx1PRIRd0iRbzN6BDnUyFV+4=";
+    hash = "sha256-QqPyb5APhrEjI4VGQ4VYmkcKE56H33f+m3A01lnURvo=";
   };
 
-  vendorHash = "sha256-U/19X5iY7IHOHkbTADT4ueCJBPh/ryI4PCfg8ZbMLzU=";
+  vendorHash = "sha256-/MuY4Dsr2SMYdXHcQf08uPviu3S4VDDiIPjWiD71ZIM=";
 
   ldflags = [
     "-s"
