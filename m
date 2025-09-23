From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul: remove adamcstephens as maintainer
Date: Tue, 23 Sep 2025 13:00:15 +0000
Message-ID: <445535.patch.f59e6d5c01c7@nixpkgs.nixlore.dev>
In-Reply-To: <445535@nixpkgs.nixlore.dev>
References: <445535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445535/commits/f59e6d5c01c7633ec6635338f64d42478ae28a5f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consul/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index df967425cd9f..29c7dcb246d1 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -57,7 +57,6 @@ buildGoModule rec {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.bsl11;
     maintainers = with lib.maintainers; [
-      adamcstephens
       vdemeester
       nh2
       techknowlogick
