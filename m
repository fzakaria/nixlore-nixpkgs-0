From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] fishPlugins.bass: modernize
Date: Tue, 11 Nov 2025 20:10:08 +0000
Message-ID: <460756.patch.d65b2218b3ad@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/d65b2218b3ad1a7461151a5420546202cc4fd45a
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/bass.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/bass.nix b/pkgs/shells/fish/plugins/bass.nix
index 4894e95c2b47..2749828cbafe 100644
--- a/pkgs/shells/fish/plugins/bass.nix
+++ b/pkgs/shells/fish/plugins/bass.nix
@@ -5,13 +5,13 @@
   python3,
 }:
 
-buildFishPlugin rec {
+buildFishPlugin {
   pname = "bass";
   version = "1.0-unstable-2021-02-18";
 
   src = fetchFromGitHub {
     owner = "edc";
-    repo = pname;
+    repo = "bass";
     rev = "2fd3d2157d5271ca3575b13daec975ca4c10577a";
     sha256 = "0mb01y1d0g8ilsr5m8a71j6xmqlyhf8w4xjf00wkk8k41cz3ypky";
   };
