From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fio-plot: init at 1.1.16
Date: Tue, 19 Aug 2025 13:59:26 +0000
Message-ID: <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
In-Reply-To: <435004@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004/commits/a477a2ce973030f9b52591ed41b4e93caa0a2702
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio-plot/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fio-plot/package.nix b/pkgs/by-name/fi/fio-plot/package.nix
index 51550277c5dd..ef558e4879ec 100644
--- a/pkgs/by-name/fi/fio-plot/package.nix
+++ b/pkgs/by-name/fi/fio-plot/package.nix
@@ -1,5 +1,4 @@
 {
-  fio,
   python3Packages,
 }:
 (python3Packages.toPythonApplication python3Packages.fio_plot).overrideAttrs (old: {
