From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: update mbedtls version
Date: Fri, 10 Oct 2025 22:45:03 +0000
Message-ID: <450824.patch.6dfd73bd03c7@nixpkgs.nixlore.dev>
In-Reply-To: <450824@nixpkgs.nixlore.dev>
References: <450824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450824/commits/6dfd73bd03c7e5a3e64249ee9f960b738eefd125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mbedtls_2` is marked as insecure in #450688 as Mbed TLS 2 is no longer maintained
---
 pkgs/applications/misc/lutris/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index 98f5c355d226..28035da8dce6 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -102,7 +102,7 @@ buildFHSEnv {
       gettext
       portaudio
       miniupnpc
-      mbedtls_2
+      mbedtls
       lzo
       sfml
       gsm
