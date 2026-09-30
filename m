From: "Huayu Zhang" <zhanghuayu.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition: 156.0b4 -> 158.0b1
Date: Wed, 30 Sep 2026 03:47:58 +0000
Message-ID: <568484.patch.af339e3335a2@nixpkgs.nixlore.dev>
In-Reply-To: <568484@nixpkgs.nixlore.dev>
References: <568484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568484/commits/af339e3335a2c07ca3113d92fedf428540842010
X-GitHub-Login: levihuayuzhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Huayu Zhang <zhanghuayu.dev@gmail.com>
---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 6c108c475094..06a78af1235c 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,12 +10,12 @@
 (buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "156.0b4";
+  version = "158.0b1";
   applicationName = "Firefox Developer Edition";
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "5ebdcd33004516625f90f1862b66198e80b906074371cfa2be22e44666fecbe5f93301290427f2860b45a94918d645ae0a26eed32c78b46136c745b1dcf89a1b";
+    sha512 = "B4Dj9Y2N0/UYY6pbOr/+1ZqFrWk/mhXlneDXy5Jvaa7vo11ovdz+uI0UgojnrFzwPds7M7JU2w54HK0HY0ysFg==";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
