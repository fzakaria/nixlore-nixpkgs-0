From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] openssh: update changelog
Date: Tue, 28 Apr 2026 22:01:16 +0000
Message-ID: <514568.patch.e26464f08a93@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/e26464f08a93dc269ba1f4b901396e950fc4e858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index deeab329d6cd..eae951e43890 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -308,7 +308,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Implementation of the SSH protocol${extraDesc}";
     homepage = "https://www.openssh.com/";
-    changelog = "https://www.openssh.com/releasenotes.html";
+    changelog = "https://www.openssh.org/releasenotes.html";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = extraMeta.maintainers or [ ];
