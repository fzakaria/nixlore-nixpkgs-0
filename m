From: "Anthony Rodriguez" <anthony@nezia.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: fix hash mismatch
Date: Tue, 12 Aug 2025 21:03:31 +0000
Message-ID: <433204.patch.4612d602911d@nixpkgs.nixlore.dev>
In-Reply-To: <433204@nixpkgs.nixlore.dev>
References: <433204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433204/commits/4612d602911d8d462a541b6608ccc4453597bc25
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index e524920e0918..1f3d89f058ca 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -45,7 +45,7 @@ let
       repo = "bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-RTLlNB6eiesXZayC69hpnXQsAgmPuaJTC+18Q6KzAP0=";
+      hash = "sha256-0ROwETpIa0j7gRhvLMFI9Sz2HEsAuUkQGg0jZef6o/g=";
     };
 
     nativeBuildInputs = [
