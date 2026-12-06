From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: 33.4.1 -> 33.4.2
Date: Sun, 06 Dec 2026 10:16:55 +0000
Message-ID: <598272.patch.b8cbff77134a@nixpkgs.nixlore.dev>
In-Reply-To: <598272@nixpkgs.nixlore.dev>
References: <598272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598272/commits/b8cbff77134a796e1577e7430c3ff562c83fbb1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-posh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index c504f6b82721..9f54628e86a2 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "oh-my-posh";
-  version = "33.4.1";
+  version = "33.4.2";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = "oh-my-posh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xWloizNdR+1ddrRjrRzWP/0PQ7r2rMHejEBAzk+Z1U8=";
+    hash = "sha256-fRTIktlA4EFV37M3capuD4KsHki9kXQ3NtgMtMXZ/Jk=";
   };
 
   vendorHash = "sha256-Oq5S3zlhryG22dM03ymEtammorrdg+TGNcml2/21OEY=";
