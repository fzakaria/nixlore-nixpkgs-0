From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-deluge-exporter: 2.4.0-unstable-2024-06-02 -> 2.4.0
Date: Sun, 07 Sep 2025 05:12:13 +0000
Message-ID: <440825.patch.92a19c2965f5@nixpkgs.nixlore.dev>
In-Reply-To: <440825@nixpkgs.nixlore.dev>
References: <440825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440825/commits/92a19c2965f5dde8f7cb0b9eeeddec727cbe9fe0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-deluge-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix b/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
index c92fb681a316..0944882e0047 100644
--- a/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "deluge-exporter";
-  version = "2.4.0-unstable-2024-06-02";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
