From: "Reputable2722" <153411261+Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redact: 0.18.0 -> 0.21.18
Date: Tue, 07 Apr 2026 16:45:51 +0000
Message-ID: <507657.patch.cc49931e1674@nixpkgs.nixlore.dev>
In-Reply-To: <507657@nixpkgs.nixlore.dev>
References: <507657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507657/commits/cc49931e1674f5d98d1be6c6de97ec23d73055a3
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Reputable2722 <153411261+Reputable2772@users.noreply.github.com>
---
 pkgs/by-name/re/redact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redact/package.nix b/pkgs/by-name/re/redact/package.nix
index b04f6be12d16..f54e03efa8e4 100644
--- a/pkgs/by-name/re/redact/package.nix
+++ b/pkgs/by-name/re/redact/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "redact";
-  version = "0.18.0";
+  version = "0.21.18";
   src = fetchurl {
     url = "https://update-desktop.redact.dev/build/Redact-${version}.AppImage";
-    hash = "sha256-qqqf8BAwXEKgZwl6vsPw/0S+qItz5ZqB59DJkW9q1xc=";
+    hash = "sha256-NnOQIVv/Y4C+qR5TsXh7rQq/WOYd7Vdtfru4x78djZA=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname src version; };
 in
