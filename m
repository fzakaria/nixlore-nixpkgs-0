From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests/forgejo: tebriel added to maintainers
Date: Tue, 02 Sep 2025 23:09:35 +0000
Message-ID: <439739.patch.7fb53a9eeb4d@nixpkgs.nixlore.dev>
In-Reply-To: <439739@nixpkgs.nixlore.dev>
References: <439739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439739/commits/7fb53a9eeb4db19b602f7c0eee6977240b32ceab
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/forgejo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index a35ee87ff68c..ae78b75dc7f8 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -34,6 +34,7 @@ let
       meta.maintainers = with lib.maintainers; [
         bendlas
         emilylange
+        tebriel
       ];
 
       nodes = {
