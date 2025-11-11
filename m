From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] fishPlugins.github-copilot-cli-fish: modernise
Date: Tue, 11 Nov 2025 20:10:10 +0000
Message-ID: <460756.patch.1b047dbd28f2@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/1b047dbd28f222cbf6b12c060c7ae923dd4a3bdc
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/github-copilot-cli-fish.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix b/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
index 0a6b078aad78..a0a9761a1db4 100644
--- a/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
+++ b/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
@@ -10,8 +10,8 @@ buildFishPlugin rec {
 
   src = fetchFromGitHub {
     owner = "z11i";
-    repo = pname;
-    rev = version;
+    repo = "github-copilot-cli.fish";
+    tag = version;
     hash = "sha256-CFXbeO0euC/UtvQV0KCz4WQfdJgsuXKPM6M9oaw7hvg=";
   };
 
