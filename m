From: "Ishan Jain" <contact@ishanjain.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bentopdf: 2.8.7 -> 2.8.8
Date: Mon, 31 Aug 2026 04:06:41 +0000
Message-ID: <558232.patch.a02b5a1b6716@nixpkgs.nixlore.dev>
In-Reply-To: <558232@nixpkgs.nixlore.dev>
References: <558232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558232/commits/a02b5a1b6716c1586ed7b6d5247f4b1114594bbb
X-GitHub-Login: ishanjain28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
index d6561c0f287f..f9b105b8ecd3 100644
--- a/pkgs/by-name/be/bentopdf/package.nix
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -8,15 +8,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bentopdf";
-  version = "2.8.7";
+  version = "2.8.8";
 
   src = fetchFromGitHub {
     owner = "alam00000";
     repo = "bentopdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SduYMgRs5IOLNJx1tHCp/UpUhB8vDzRfLY0ZzTUQrQI=";
+    hash = "sha256-dfQXsTEM0dOV9cJpZr5xD+fjruHNHlcOyjDVjmGzREY=";
   };
-  npmDepsHash = "sha256-nKAny59NUuT45GZtXyUVihxbbFYvu1t3PVDBX8gPPws=";
+  npmDepsHash = "sha256-Zj99Oec3kn9pkV+29DqykFw0AGSCFdtCoz49i7o1fUo=";
   npmDepsFetcherVersion = 2;
 
   npmBuildFlags = [
