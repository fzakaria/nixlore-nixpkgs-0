From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trying out reordering
Date: Tue, 03 Mar 2026 14:05:25 +0000
Message-ID: <496226.patch.a3fb57e31494@nixpkgs.nixlore.dev>
In-Reply-To: <496226@nixpkgs.nixlore.dev>
References: <496226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496226/commits/a3fb57e31494ce19dac9faaa0580171011e140a4
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 15949d1cdf36..da84e44eae90 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -59,6 +59,8 @@ let
       strings = callLibs ./strings.nix;
       stringsWithDeps = callLibs ./strings-with-deps.nix;
 
+      systems = callLibs ./systems;
+
       # packaging
       customisation = callLibs ./customisation.nix;
       derivations = callLibs ./derivations.nix;
@@ -75,7 +77,6 @@ let
       # constants
       licenses = callLibs ./licenses.nix;
       sourceTypes = callLibs ./source-types.nix;
-      systems = callLibs ./systems;
 
       # serialization
       cli = callLibs ./cli.nix;
