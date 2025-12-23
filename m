From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iperf2: add maintainer
Date: Tue, 23 Dec 2025 15:54:00 +0000
Message-ID: <473609.patch.4c40aa44394e@nixpkgs.nixlore.dev>
In-Reply-To: <473609@nixpkgs.nixlore.dev>
References: <473609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473609/commits/4c40aa44394e6573bce54cb87b1ea5eeedee7dc2
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iperf/2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
index d749be1b8332..adf7d57d5249 100644
--- a/pkgs/tools/networking/iperf/2.nix
+++ b/pkgs/tools/networking/iperf/2.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ randomizedcoder ];
 
     # prioritize iperf3
     priority = 10;
