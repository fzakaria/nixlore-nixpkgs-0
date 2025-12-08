From: "YongDo-Hyun" <97219311+YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] projtlauncher-unwrapped: fixed description
Date: Mon, 08 Dec 2025 20:01:32 +0000
Message-ID: <469082.patch.b62bdc5fa0ce@nixpkgs.nixlore.dev>
In-Reply-To: <469082@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082/commits/b62bdc5fa0cefdfc9d1a71b05bd185c34717f913
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projtlauncher-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
index 7f8d4e5a1af1..1f445291fa08 100644
--- a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "A free and open-source Minecraft launcher";
+    description = "Free, open-source Minecraft launcher";
     longDescription = ''
       This application lets you create and manage multiple
       independent Minecraft instances, each with its own
