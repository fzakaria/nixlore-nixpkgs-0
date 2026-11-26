From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] temurin-bin: enable structuredAttrs
Date: Thu, 26 Nov 2026 21:34:58 +0000
Message-ID: <593859.patch.4ad002dbdd67@nixpkgs.nixlore.dev>
In-Reply-To: <593859@nixpkgs.nixlore.dev>
References: <593859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593859/commits/4ad002dbdd67b9635f859ccd74d65db1a07fa139
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 1f713ce9297a..31063b000adf 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -154,6 +154,8 @@ let
         home = result;
       };
 
+      __structuredAttrs = true;
+
       meta = {
         license = with lib.licenses; [
           gpl2
