From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 25.3.6.56-lts -> 25.8.2.29-lts
Date: Fri, 05 Sep 2025 14:02:20 +0000
Message-ID: <440430.patch.79a299b8bf46@nixpkgs.nixlore.dev>
In-Reply-To: <440430@nixpkgs.nixlore.dev>
References: <440430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440430/commits/79a299b8bf463aef50bd77d8c3bfc6f9ba578ac8
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 58a48489078f..6ba0f7439e1e 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.3.6.56-lts";
-  hash = "sha256-wpC6uw811IWImLWAatYbghp3aZ+esEEBFng6AHIesK4=";
+  version = "25.8.2.29-lts";
+  hash = "sha256-S+1fZuYlZUMkiBlMtufMT5aAi9uwbFMjYW7Dmkt/Now=";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex"
