From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] fishPlugins.pisces: modernise
Date: Tue, 11 Nov 2025 20:10:12 +0000
Message-ID: <460756.patch.ad9655a1c164@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/ad9655a1c1646db2ea23ece5b54f45e8d58dfe23
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pisces.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/pisces.nix b/pkgs/shells/fish/plugins/pisces.nix
index 0ddbe19c83b3..cd768233ae3b 100644
--- a/pkgs/shells/fish/plugins/pisces.nix
+++ b/pkgs/shells/fish/plugins/pisces.nix
@@ -10,9 +10,9 @@ buildFishPlugin rec {
 
   src = fetchFromGitHub {
     owner = "laughedelic";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
+    repo = "pisces";
+    tag = "v${version}";
+    hash = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
   };
 
   meta = {
