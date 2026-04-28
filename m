From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/42] google-cloud-sdk: update changelog
Date: Tue, 28 Apr 2026 22:01:08 +0000
Message-ID: <514568.patch.ca5d5b6701d9@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/ca5d5b6701d979300c5da538bc3ddabdf1a896bf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
index d72d60a32fbe..0b4bd6d2512b 100644
--- a/pkgs/by-name/go/google-cloud-sdk/package.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/package.nix
@@ -212,7 +212,7 @@ stdenv.mkDerivation rec {
     # This package contains vendored dependencies. All have free licenses.
     license = lib.licenses.free;
     homepage = "https://cloud.google.com/sdk/";
-    changelog = "https://cloud.google.com/sdk/docs/release-notes";
+    changelog = "https://docs.cloud.google.com/sdk/docs/release-notes";
     maintainers = with lib.maintainers; [
       iammrinal0
       marcusramberg
