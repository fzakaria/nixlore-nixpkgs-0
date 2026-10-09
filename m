From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ayugram-desktop: 7.0.9 -> 7.2.9
Date: Fri, 09 Oct 2026 10:41:47 +0000
Message-ID: <572088.patch.ef6291701f98@nixpkgs.nixlore.dev>
In-Reply-To: <572088@nixpkgs.nixlore.dev>
References: <572088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572088/commits/ef6291701f9838330589e6a67bb9e1c99b7c7e94
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 644ea847dd29b2747a2810bc5fe619c9de121e44)
---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 0228b5cb060d..5781bb56663a 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -12,16 +12,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "7.0.9";
+      version = "7.2.9";
 
       src = fetchFromGitHub {
         owner = "AyuGram";
         repo = "AyuGramDesktop";
-        # tag = "v${finalAttrs.version}";
-        # v7.0.9 tag contains a codegen bug due to an outdated submodule
-        # https://github.com/AyuGram/codegen/pull/3
-        rev = "db3b9891cb0b04ebb7d8c0e71ada3bcc669b910a";
-        hash = "sha256-JSx6qPpVul3NX8stNZzZX/ckNBQ3uXZP7lofb6eWauM=";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-JlZWJ+fWdJqgDMpPFLfkfFp/O65eQaA8GQD6ZY/SI/k=";
         fetchSubmodules = true;
       };
 
