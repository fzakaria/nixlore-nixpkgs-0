From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] fcitx5-mozc: update bazel_7 deps fod
Date: Thu, 02 Apr 2026 19:50:03 +0000
Message-ID: <506108.patch.87a392a1e67f@nixpkgs.nixlore.dev>
In-Reply-To: <506108@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108/commits/87a392a1e67f47bbae3e692e38172fc8cf1b60b2
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mozc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 13ef1ba8f034..01903a035970 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -69,7 +69,7 @@ buildBazelPackage {
       rm -rv "$bazelOut"/external/host_platform
     '';
 
-    hash = "sha256-ZjrXMQwxlaU5YGZtBZ+D2XBQHnOk+zV+a9cmkf3U5NU=";
+    hash = lib.fakeHash; # "sha256-ZjrXMQwxlaU5YGZtBZ+D2XBQHnOk+zV+a9cmkf3U5NU=";
   };
 
   preConfigure = ''
