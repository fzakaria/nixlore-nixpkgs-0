From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustlock: init at 1.0
Date: Thu, 09 Apr 2026 19:32:11 +0000
Message-ID: <508408.patch.a9ba2d1ed2b6@nixpkgs.nixlore.dev>
In-Reply-To: <508408@nixpkgs.nixlore.dev>
References: <508408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508408/commits/a9ba2d1ed2b61d7c05d947e5de62bf3b8695de3f
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustlock/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rustlock/package.nix b/pkgs/by-name/ru/rustlock/package.nix
index e3fa04be7a9c..b06ef380dfb5 100644
--- a/pkgs/by-name/ru/rustlock/package.nix
+++ b/pkgs/by-name/ru/rustlock/package.nix
@@ -45,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/JorySeverijnse/rustlock";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ JorySeverijnse ];
     mainProgram = "rustlock";
   };
 })
