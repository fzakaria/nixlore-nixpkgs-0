From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.alpaka: add version prefix to unstable version
Date: Thu, 19 Feb 2026 10:57:56 +0000
Message-ID: <492055.patch.6e91f21312c9@nixpkgs.nixlore.dev>
In-Reply-To: <492055@nixpkgs.nixlore.dev>
References: <492055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492055/commits/6e91f21312c9b3f4a241573c096ecf19b9209eec
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/alpaka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/misc/alpaka/default.nix b/pkgs/kde/misc/alpaka/default.nix
index 3b3c1828a8e1..a19a4ac91836 100644
--- a/pkgs/kde/misc/alpaka/default.nix
+++ b/pkgs/kde/misc/alpaka/default.nix
@@ -5,7 +5,7 @@
 }:
 mkKdeDerivation {
   pname = "alpaka";
-  version = "unstable-2024-02-27";
+  version = "0-unstable-2024-02-27";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
