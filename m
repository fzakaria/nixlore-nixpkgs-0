From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.coquelicot: 3.4.4 -> 3.4.5
Date: Fri, 28 Aug 2026 06:42:40 +0000
Message-ID: <557263.patch.ee6d9188ed34@nixpkgs.nixlore.dev>
In-Reply-To: <557263@nixpkgs.nixlore.dev>
References: <557263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557263/commits/ee6d9188ed34fa7645244d18853ea494bf4d9ac7
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/coquelicot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/coquelicot/default.nix b/pkgs/development/rocq-modules/coquelicot/default.nix
index 4d63ba5d684a..50a5eafe9983 100644
--- a/pkgs/development/rocq-modules/coquelicot/default.nix
+++ b/pkgs/development/rocq-modules/coquelicot/default.nix
@@ -20,6 +20,7 @@ let
       in
       with lib.versions;
       lib.switch coq.coq-version [
+        (case (range "8.12" "9.3") "3.4.5")
         (case (range "8.12" "9.1") "3.4.4")
         (case (range "8.12" "9.1") "3.4.3")
         (case (range "8.12" "8.20") "3.4.2")
@@ -29,6 +30,7 @@ let
         (case (range "8.8" "8.13") "3.1.0")
         (case (range "8.5" "8.9") "3.0.2")
       ] null;
+    release."3.4.5".hash = "sha256-cqlfyfNw04kg8x70dWmLi3+BwWBXoAirsNhXmwi7whU=";
     release."3.4.4".hash = "sha256-xuL1ZpAfiBvQwXGjS7aN2N7KqSZlw+ywB8HvL9/Bjqs=";
     release."3.4.3".hash = "sha256-bzzAIENU2OYTtmdBU9Xw8zyBvz9vqTiqjWSm7RnXXRA=";
     release."3.4.2".hash = "sha256-aBTF8ZKu67Rb3ryCqFyejUXf/65KgG8i5je/ZMFSrj4=";
