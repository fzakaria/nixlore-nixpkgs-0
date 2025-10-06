From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] consul: remove adamcstephens as maintainer
Date: Mon, 06 Oct 2025 21:23:29 +0000
Message-ID: <449262.patch.72edb8ee60bd@nixpkgs.nixlore.dev>
In-Reply-To: <449262@nixpkgs.nixlore.dev>
References: <449262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449262/commits/72edb8ee60bd582dc169830c3cc17e42d7aa8f89
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f59e6d5c01c7633ec6635338f64d42478ae28a5f)
---
 pkgs/by-name/co/consul/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 4eda61c6fb08..71df08a25c04 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -57,7 +57,6 @@ buildGo125Module rec {
     platforms = platforms.linux ++ platforms.darwin;
     license = licenses.bsl11;
     maintainers = with maintainers; [
-      adamcstephens
       vdemeester
       nh2
       techknowlogick
