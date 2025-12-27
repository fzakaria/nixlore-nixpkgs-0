From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: 12 -> 13
Date: Sat, 27 Dec 2025 12:12:24 +0000
Message-ID: <474547.patch.fe1ea534d93a@nixpkgs.nixlore.dev>
In-Reply-To: <474547@nixpkgs.nixlore.dev>
References: <474547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474547/commits/fe1ea534d93a1e14bfa7ba977131886cb306871f
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   | 4 ++--
 pkgs/by-name/gr/grayjay/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index 5777b554270e..51247df06851 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -16,8 +16,8 @@
   },
   {
     "pname": "FCastSenderSDKDotnet",
-    "version": "0.0.3",
-    "hash": "sha256-5pca9ywSOTVbNsuHKT980hz5sfWe8QQ0HzXwedqfF7M="
+    "version": "0.0.5",
+    "hash": "sha256-UTCgJ1M0n7PcVoU/7slh5sFitJ+t7ZdgkdUDZ5CVvGk="
   },
   {
     "pname": "Fizzler",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index e0f247491023..18d0fe18b2a7 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -35,13 +35,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "12";
+  version = "13";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-KVmik/YaJAr76QwXYRajXj7EVTJBs2NdbkDvIpLxlFc=";
+    hash = "sha256-AKFPPfz5Cbk6fI0H6E3Q+KUvPW4YbVSKcQZUrJCyHeE=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
@@ -184,7 +184,7 @@ buildDotnetModule (finalAttrs: {
         "https://gitlab.futo.org/api/v4/projects/videostreaming%2FGrayjay%2EDesktop/repository/archive.tar.gz?sha=refs%2Ftags%2F10"
       ];
     })
-    (finalAttrs.passthru.fetch-deps)
+    finalAttrs.passthru.fetch-deps
   ];
 
   meta = {
