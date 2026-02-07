From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: 2.4.0-unstable-2026-01-30 -> 26.02.0-unstable-2026-04-29
Date: Sat, 07 Feb 2026 20:28:16 +0000
Message-ID: <488081.patch.b27107bb15bb@nixpkgs.nixlore.dev>
In-Reply-To: <488081@nixpkgs.nixlore.dev>
References: <488081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488081/commits/b27107bb15bb60b5cfee5b72d718ce85e4ac6c9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 95c7aa993fb2..4c771852ffae 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -63,12 +63,12 @@ let
     };
   };
   unstable = {
-    version = "2.4.0-unstable-2026-01-30";
+    version = "26.02.0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "2166130136223373dad2ef3fb72e4cbd129cb468";
-      hash = "sha256-Iw4UAKjFnV+NiG77VOfHUHPle5+YAIavtGmtrD3Uebw=";
+      rev = "525bf1af642c30af04e4df5345e6d798c0a4d8a1";
+      hash = "sha256-G/4gefsS2hUKo8VEt80YZOaGJSjrzXFrdHO/u33BiDw=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
