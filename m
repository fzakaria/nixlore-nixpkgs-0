From: "Peronia" <git.hub@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: 0.31.1 -> 0.32.0
Date: Fri, 06 Nov 2026 09:25:05 +0000
Message-ID: <583938.patch.bac67bac09e6@nixpkgs.nixlore.dev>
In-Reply-To: <583938@nixpkgs.nixlore.dev>
References: <583938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583938/commits/bac67bac09e69506a30b759ad22bef97322fe151
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index b0313ee085d4..b1d32f042026 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -12,18 +12,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "stash";
-  version = "0.31.1";
-  appDate = "2026-04-13 01:48:00";
-  gitHash = "4de2351e";
+  version = "0.32.0";
+  appDate = "2026-11-02 16:51:05";
+  gitHash = "9e9ad972";
 
   src = fetchFromGitHub {
     owner = "stashapp";
     repo = "stash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YGWf2aJaVn2kdICkFhvaoPq0OW+jHF8IgLLf8/duqIo=";
+    hash = "sha256-sRyS/ZIjBUakZQGqrjR1v2D0tk3/gIcZgXNccO/RSJ8=";
   };
 
-  vendorHash = "sha256-fqnbOB3ZbU2i8op/wfyt7lEpEOEAtTdgiHbDfbd6qtQ=";
+  vendorHash = "sha256-1PvnJqHs3SWuInjAtrHx2lXGfw88iyqMsy12BhbgKUQ=";
 
   ldflags = [
     "-s"
@@ -67,7 +67,7 @@ buildGoModule (finalAttrs: {
           ;
         pnpm = pnpm_10;
         fetcherVersion = 4;
-        hash = "sha256-YWZBvUsJH0tt5YOzynNRNtL3ag1j6eDEJzuQNETqIWQ=";
+        hash = "sha256-PkBQH3MNIpqivdXBBimkjHlfj48MdeAzqPfaRyF8ekg=";
       };
 
       nativeBuildInputs = [
