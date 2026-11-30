From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkle: enable structuredAttrs for sparkle-service
Date: Mon, 30 Nov 2026 00:18:15 +0000
Message-ID: <595310.patch.9ce3bb940791@nixpkgs.nixlore.dev>
In-Reply-To: <595310@nixpkgs.nixlore.dev>
References: <595310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595310/commits/9ce3bb940791f1ed1fcb089f7aac3abeba6a60ef
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index b6090f8763c7..1d7083512be6 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -28,6 +28,8 @@ let
     pname = "sparkle-service";
     version = "0-unstable-2026-08-02";
 
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "xishang0128";
       repo = "sparkle-service";
