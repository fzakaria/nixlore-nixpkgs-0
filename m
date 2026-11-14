From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-displays: mark broken on aarch64
Date: Sat, 14 Nov 2026 18:50:28 +0000
Message-ID: <588301.patch.f2908f64a2c6@nixpkgs.nixlore.dev>
In-Reply-To: <588301@nixpkgs.nixlore.dev>
References: <588301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588301/commits/f2908f64a2c63dff1a4b8c5b16adbe7955fdee9d
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/way-displays/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/way-displays/package.nix b/pkgs/by-name/wa/way-displays/package.nix
index 7a9d72b2e86f..b368d124d146 100644
--- a/pkgs/by-name/wa/way-displays/package.nix
+++ b/pkgs/by-name/wa/way-displays/package.nix
@@ -51,5 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ simoneruffini ];
     platforms = lib.platforms.linux;
     mainProgram = "way-displays";
+    broken = stdenv.hostPlatform.isAarch64;
   };
 })
