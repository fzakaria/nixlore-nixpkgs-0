From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darwin.xcode: update meta
Date: Tue, 16 Sep 2025 16:16:57 +0000
Message-ID: <443493.patch.7870f020012b@nixpkgs.nixlore.dev>
In-Reply-To: <443493@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493/commits/7870f020012b12b95ec6ec605324f4d13e8dac49
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index e5488dc7bec3..072fb7d3f833 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -43,8 +43,8 @@ let
         '';
       };
       meta = with lib; {
-        homepage = "https://developer.apple.com/downloads/";
-        description = "Apple's XCode SDK";
+        homepage = "https://developer.apple.com/xcode/";
+        description = "Apple's Xcode developer tools";
         license = licenses.unfree;
         platforms = platforms.darwin ++ platforms.linux;
         hydraPlatforms = [ ];
