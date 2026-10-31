From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/42] gapcast: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:13 +0000
Message-ID: <581583.patch.35c2eb38d8b8@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/35c2eb38d8b8f9e1a31a5570baba8ec65ea18580
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gapcast/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ga/gapcast/package.nix b/pkgs/by-name/ga/gapcast/package.nix
index b8bbcc035285..677cd85385e3 100644
--- a/pkgs/by-name/ga/gapcast/package.nix
+++ b/pkgs/by-name/ga/gapcast/package.nix
@@ -37,6 +37,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "gapcast";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
