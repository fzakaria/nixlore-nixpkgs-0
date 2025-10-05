From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul: remove adamcstephens as maintainer
Date: Sun, 05 Oct 2025 03:46:21 +0000
Message-ID: <448728.patch.fe926efcecc6@nixpkgs.nixlore.dev>
In-Reply-To: <448728@nixpkgs.nixlore.dev>
References: <448728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448728/commits/fe926efcecc64d3b7226fd14d035c4782282215b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f59e6d5c01c7633ec6635338f64d42478ae28a5f)
---
 pkgs/by-name/co/consul/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index ffbc7ec8e493..37fd685ad9e4 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -57,7 +57,6 @@ buildGoModule rec {
     platforms = platforms.linux ++ platforms.darwin;
     license = licenses.bsl11;
     maintainers = with maintainers; [
-      adamcstephens
       vdemeester
       nh2
       techknowlogick
