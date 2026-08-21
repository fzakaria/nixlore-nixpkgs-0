From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsysprof-capture: enable strictDeps
Date: Fri, 21 Aug 2026 15:01:32 +0000
Message-ID: <555089.patch.3fbf2ca4764a@nixpkgs.nixlore.dev>
In-Reply-To: <555089@nixpkgs.nixlore.dev>
References: <555089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555089/commits/3fbf2ca4764a271e42a6588a1b23cdb7f6d1b9a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/sysprof/capture.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/profiling/sysprof/capture.nix b/pkgs/development/tools/profiling/sysprof/capture.nix
index cd2bd19fda39..ce69267128dd 100644
--- a/pkgs/development/tools/profiling/sysprof/capture.nix
+++ b/pkgs/development/tools/profiling/sysprof/capture.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation {
     ninja
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dsysprofd=none"
     "-Dgtk=false"
