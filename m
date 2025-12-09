From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: fix missing rename
Date: Tue, 09 Dec 2025 08:37:15 +0000
Message-ID: <469232.patch.fe0113d0ff66@nixpkgs.nixlore.dev>
In-Reply-To: <469232@nixpkgs.nixlore.dev>
References: <469232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469232/commits/fe0113d0ff668f1b5f36bc9ec0fbdd217a495b03
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 6e70d80c7cac..0dbfa8b80938 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -221,7 +221,7 @@ let
         jobs.metrics
         jobs.manual
         jobs.lib-tests
-        jobs.pkgs-lib-tests
+        jobs.tests.pkgs-lib.formats-tests.x86_64-linux
         jobs.stdenv.x86_64-linux
         jobs.cargo.x86_64-linux
         jobs.go.x86_64-linux
