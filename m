From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: enable structuredAttrs
Date: Wed, 28 Oct 2026 18:26:30 +0000
Message-ID: <580179.patch.2f9ea0d4abff@nixpkgs.nixlore.dev>
In-Reply-To: <580179@nixpkgs.nixlore.dev>
References: <580179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580179/commits/2f9ea0d4abffdbaae0923a75bd39c3da4dc85cec
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index c4afed154a64..6ba63d857529 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -171,6 +171,8 @@ let
           pname = "moby";
           inherit version;
 
+          __structuredAttrs = true;
+
           src = moby-src;
 
           vendorHash = null;
@@ -274,6 +276,8 @@ let
         pname = "docker";
         inherit version;
 
+        __structuredAttrs = true;
+
         src = fetchFromGitHub {
           owner = "docker";
           repo = "cli";
