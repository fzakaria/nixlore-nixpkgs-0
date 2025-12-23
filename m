From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixpkgs-reviewFull: disable auto update
Date: Tue, 23 Dec 2025 02:04:44 +0000
Message-ID: <473473.patch.e377fbce4944@nixpkgs.nixlore.dev>
In-Reply-To: <473473@nixpkgs.nixlore.dev>
References: <473473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473473/commits/e377fbce494401abd9e5aedd9648c72021333031
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-reviewFull/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix b/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
index cb0bcff21ddb..1d153dc12a65 100644
--- a/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
@@ -1,5 +1,6 @@
 { stdenv, nixpkgs-review }:
 
+# nixpkgs-update: no auto update
 nixpkgs-review.override {
   withSandboxSupport = stdenv.hostPlatform.isLinux;
   withNom = true;
