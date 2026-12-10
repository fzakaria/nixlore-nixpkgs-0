From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volanta: 1.19.2 -> 1.20.0
Date: Thu, 10 Dec 2026 19:16:55 +0000
Message-ID: <600463.patch.b6fbefcf6557@nixpkgs.nixlore.dev>
In-Reply-To: <600463@nixpkgs.nixlore.dev>
References: <600463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600463/commits/b6fbefcf6557f15bdb2fb59fcef59a37f6b5f6ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volanta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index 6e0863f161a8..8de5f3865606 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -9,11 +9,11 @@
 }:
 let
   pname = "volanta";
-  version = "1.19.2";
-  build = "edd889be";
+  version = "1.20.0";
+  build = "4255b6dd";
   src = fetchurl {
     url = "https://cdn.volanta.app/software/volanta-app/${version}-${build}/volanta-${version}.AppImage";
-    hash = "sha512-tLulnX9kZXE9OuNY5UdMNf7vPO7AfEXVuCYyFYelvdaZgXuL6PR7NHFwhXke/Qs8zY4Epg6MqXRTAV6kWpIKuA==";
+    hash = "sha256-+UE1V8gOeyyLN+XoLm69Q1CCSvYy2RrQUT6byIqfiCw=";
     curlOptsList = [
       "--user-agent"
       "Mozilla/5.0 (X11; Linux x86_64) Gecko/20100101 Firefox/160.0"
