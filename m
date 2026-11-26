From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli: 5.1 -> 5.2
Date: Thu, 26 Nov 2026 01:04:15 +0000
Message-ID: <593373.patch.cffc89f3af6a@nixpkgs.nixlore.dev>
In-Reply-To: <593373@nixpkgs.nixlore.dev>
References: <593373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593373/commits/cffc89f3af6a880d08852e0271143c3899a49c74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
index d43d53aae8b8..9877d509c0a5 100644
--- a/pkgs/by-name/an/ani-cli/package.nix
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -27,13 +27,13 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ani-cli";
-  version = "5.1";
+  version = "5.2";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lPQA3iO3F/9NS2IziQccsJ3aai6WMQy6YObdB3mDCZA=";
+    hash = "sha256-itJRdhZpB1iaisDnU6kCAwLvKiwGZH05+ik292HS4LU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
