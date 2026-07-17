From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] speechd: set __structuredAttrs and strictDeps to true
Date: Fri, 17 Jul 2026 19:50:06 +0000
Message-ID: <543036.patch.c463df44b31c@nixpkgs.nixlore.dev>
In-Reply-To: <543036@nixpkgs.nixlore.dev>
References: <543036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543036/commits/c463df44b31c3454f94668dfe982e74eb507e4dd
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index e426834ff25a..d7f3b1b0af39 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "speech-dispatcher";
   version = "0.12.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     repo = "speechd";
     owner = "brailcom";
