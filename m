From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openvswitch: add booxter to maintainers
Date: Tue, 16 Sep 2025 16:43:10 +0000
Message-ID: <443500.patch.090c49f381d3@nixpkgs.nixlore.dev>
In-Reply-To: <443500@nixpkgs.nixlore.dev>
References: <443500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443500/commits/090c49f381d3d5ce206ed62619f6a5f8461cb968
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihrachyshka@nvidia.com>
---
 pkgs/by-name/op/openvswitch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index f21df7e9b0d4..112f08c29488 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -163,6 +163,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       adamcstephens
+      booxter
       kmcopper
       netixx
       xddxdd
