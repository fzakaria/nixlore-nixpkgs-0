From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawy: 1.0.1 -> 1.0.2
Date: Tue, 28 Jul 2026 15:11:14 +0000
Message-ID: <546725.patch.3c9b6f7e93a7@nixpkgs.nixlore.dev>
In-Reply-To: <546725@nixpkgs.nixlore.dev>
References: <546725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546725/commits/3c9b6f7e93a7e3113435b41f5eff35f18b30a3a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit dd1179132c8450622b474cc77e4c5738c8ba1d46)
---
 pkgs/by-name/dr/drawy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
index c44ef3ca7ba6..8b38a0af1e16 100644
--- a/pkgs/by-name/dr/drawy/package.nix
+++ b/pkgs/by-name/dr/drawy/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawy";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "drawy";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Y6CAdHgcCK9lIae+CwqSGml+FAvVzLzyIAKdw85dKmQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lFI4q5/RKA49rcI2iSJuwYfShgOjM+EAfXM+5ZSG8SA=";
   };
 
   __structuredAttrs = true;
