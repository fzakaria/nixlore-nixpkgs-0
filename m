From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uiua-unstable: 0.19.0-rc.1 -> 0.19.1
Date: Sat, 05 Sep 2026 20:24:02 +0000
Message-ID: <560317.patch.a02431e66914@nixpkgs.nixlore.dev>
In-Reply-To: <560317@nixpkgs.nixlore.dev>
References: <560317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560317/commits/a02431e66914672afb101ea283099af8727f44ef
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index bddbdc88ef0a..6390413c3f2d 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,8 +1,8 @@
 rec {
-  version = "0.19.0-rc.1";
+  version = "0.19.1";
   tag = version;
-  hash = "sha256-xN154QH0CxPaoAN8oa5jj3G/wBRQgdBmYYnv0qMjShs=";
-  cargoHash = "sha256-lC3hm6cdd7IyjjsGvXX39JAqVfA6SEkV0kEnXL83sC4=";
+  hash = "sha256-wDMOFbwATIp0+wwlGxm5yEqnw7EtNc/savQy3RI2a/8=";
+  cargoHash = "sha256-eKfqPipGrrKQZLVKyHPYyeGHl8xQEIm4X5I1lfEwdxA=";
   updateScript = ./update-unstable.sh;
   patches = [ ./0001-no-network-test.patch ];
 }
