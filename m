From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashlabel-yxwl: update list of compatible hardware
Date: Tue, 31 Mar 2026 16:50:41 +0000
Message-ID: <505401.patch.047fc557f93c@nixpkgs.nixlore.dev>
In-Reply-To: <505401@nixpkgs.nixlore.dev>
References: <505401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505401/commits/047fc557f93c6a846274edc352cd730714bbdc21
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://help.flashlabel.com/support/solutions/articles/150000191214
---
 pkgs/by-name/fl/flashlabel-yxwl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
index b862bfd7cb38..ba3f85b4b3e8 100644
--- a/pkgs/by-name/fl/flashlabel-yxwl/package.nix
+++ b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
@@ -67,7 +67,10 @@ stdenv.mkDerivation rec {
         - A81
         - A81H
         - C80
+        - C801
         - C80H
+        - C80S1
+        - C80Y1
         - D80
         - D80 Pro
         - Y8
