From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: update mbedtls version
Date: Sat, 25 Oct 2025 11:15:57 +0000
Message-ID: <455509.patch.cbf004ee9b6b@nixpkgs.nixlore.dev>
In-Reply-To: <455509@nixpkgs.nixlore.dev>
References: <455509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455509/commits/cbf004ee9b6ba1a8c93a22516f71c92a71740f58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mbedtls_2` is marked as insecure in #450688 as Mbed TLS 2 is no longer maintained

(cherry picked from commit 6dfd73bd03c7e5a3e64249ee9f960b738eefd125)
---
 pkgs/applications/misc/lutris/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index af0a3989708a..92788c8082e0 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -103,7 +103,7 @@ buildFHSEnv {
       gettext
       portaudio
       miniupnpc
-      mbedtls_2
+      mbedtls
       lzo
       sfml
       gsm
