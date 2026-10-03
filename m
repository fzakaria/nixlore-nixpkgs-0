From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lexbor: 3.1.0-unstable-2026-09-17 -> 3.1.0-unstable-2026-09-28
Date: Sat, 03 Oct 2026 17:45:44 +0000
Message-ID: <569907.patch.16b7ff652b17@nixpkgs.nixlore.dev>
In-Reply-To: <569907@nixpkgs.nixlore.dev>
References: <569907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569907/commits/16b7ff652b178cf081859f3007f5062eaa21037d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexbor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
index 8a0258034365..19d882a84734 100644
--- a/pkgs/by-name/le/lexbor/package.nix
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -9,13 +9,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lexbor";
 
   # https://github.com/lexbor/lexbor/blob/${finalAttr.src.rev}/source/lexbor/core/base.h#L29-L31
-  version = "3.1.0-unstable-2026-09-17";
+  version = "3.1.0-unstable-2026-09-28";
 
   src = fetchFromGitHub {
     owner = "lexbor";
     repo = "lexbor";
-    rev = "61ef2bc586e1a8a42d257b5b3e6a83689d4b8bce";
-    hash = "sha256-XwalZYWJ33t92ld7MlhKefm8BK6zdsZzJp/KIpRQG+Y=";
+    rev = "f4cbbcd91359a0ec9499e3ce7e263de629482d61";
+    hash = "sha256-Qj8/JWLc4Pjgu1EvnJjxlSygFWmV+7ts5jTmUg14imk=";
   };
 
   nativeBuildInputs = [
