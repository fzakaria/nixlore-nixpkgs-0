From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] publii: remove broken changelog link
Date: Mon, 29 Dec 2025 15:25:39 +0000
Message-ID: <475071.patch.ca193e28e3a1@nixpkgs.nixlore.dev>
In-Reply-To: <475071@nixpkgs.nixlore.dev>
References: <475071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475071/commits/ca193e28e3a130c2ab006d3b702e2cb655b394e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index 6ab1fd50b72f..f239f5a5bbe6 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
       quickly and easily; perfect for anyone who wants a fast, secure website in a flash.
     '';
     homepage = "https://getpublii.com";
-    changelog = "https://github.com/getpublii/publii/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = [
     ];
