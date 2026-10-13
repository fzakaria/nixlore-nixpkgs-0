From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tor-browser: 15.0.24 -> 15.0.25
Date: Tue, 13 Oct 2026 01:19:11 +0000
Message-ID: <573433.patch.e49e3a1c5aea@nixpkgs.nixlore.dev>
In-Reply-To: <573433@nixpkgs.nixlore.dev>
References: <573433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573433/commits/e49e3a1c5aeab6e045553f747443f33d087a9d6a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/tbb-15.0.25-build1/projects/browser/Bundle-Data/Docs-TBB/ChangeLog.txt

unfortunately, this release has no corresponding firefox esr as firefox
140esr became end-of-life on 2026-09-29. this release contains security
fixes backported from ff 158, but hopefully 16.0/153esr is released
soon….
---
 pkgs/by-name/to/tor-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index f46ebcbd6753..8bc8f9d74f06 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -102,7 +102,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_7 ]
   );
 
-  version = "15.0.24";
+  version = "15.0.25";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -112,7 +112,7 @@ let
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-sD7vtuvirLU6HWT4LJXA3wztnA+dYmWG6MbIHZgF1gQ=";
+      hash = "sha256-N0Mtb02bHxGQuiz7vUq52tXM1SwUqkeiF5XQgnP0oWU=";
     };
 
     i686-linux = fetchurl {
@@ -122,7 +122,7 @@ let
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-i686-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-i686-${version}.tar.xz"
       ];
-      hash = "sha256-Dusy1rVGcT31aEq4fi+YRMnAr3Kmw5YkIabb2bC3wIQ=";
+      hash = "sha256-LINmAeD0myG5qs6MnfYTzR3gFGjA8Cxn1i4b3qamdqk=";
     };
   };
 
