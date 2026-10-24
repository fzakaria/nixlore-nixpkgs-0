From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah-unwrapped: 1.45.2 -> 1.46.0
Date: Sat, 24 Oct 2026 09:25:58 +0000
Message-ID: <578225.patch.78cf82879fb0@nixpkgs.nixlore.dev>
In-Reply-To: <578225@nixpkgs.nixlore.dev>
References: <578225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578225/commits/78cf82879fb0a2dfe3beb2948348af826070a754
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildah-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildah-unwrapped/package.nix b/pkgs/by-name/bu/buildah-unwrapped/package.nix
index 78cd3c8161aa..3fdbec6fd434 100644
--- a/pkgs/by-name/bu/buildah-unwrapped/package.nix
+++ b/pkgs/by-name/bu/buildah-unwrapped/package.nix
@@ -18,13 +18,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "buildah";
-  version = "1.45.2";
+  version = "1.46.0";
 
   src = fetchFromGitHub {
     owner = "podman-container-tools";
     repo = "buildah";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yQdNXzGdC7hnISw4jD5qnKiW8rSIoljgASC/TP4yMD4=";
+    hash = "sha256-9Y2p2AMrS0yeMcO+UCDc7Ryn/ii3+CSunkcSGWYaYC8=";
   };
 
   outputs = [
