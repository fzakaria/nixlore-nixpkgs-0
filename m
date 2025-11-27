From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] utf8proc: remove superfluous comment
Date: Thu, 27 Nov 2025 16:27:38 +0000
Message-ID: <465667.patch.9e51fc9f9211@nixpkgs.nixlore.dev>
In-Reply-To: <465667@nixpkgs.nixlore.dev>
References: <465667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465667/commits/9e51fc9f9211acf5255b2560a50c7d00c7d4474c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8proc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ut/utf8proc/package.nix b/pkgs/by-name/ut/utf8proc/package.nix
index 92657f0a02e0..667657e716b7 100644
--- a/pkgs/by-name/ut/utf8proc/package.nix
+++ b/pkgs/by-name/ut/utf8proc/package.nix
@@ -7,7 +7,6 @@
   tmux,
   fcft,
   arrow-cpp,
-  # build config
   enableStatic ? stdenv.hostPlatform.isStatic,
 }:
 
