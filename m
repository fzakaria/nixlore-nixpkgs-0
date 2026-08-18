From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mango: add samiser to maintainers
Date: Tue, 18 Aug 2026 07:43:45 +0000
Message-ID: <553830.patch.8519f86f37ca@nixpkgs.nixlore.dev>
In-Reply-To: <553830@nixpkgs.nixlore.dev>
References: <553830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553830/commits/8519f86f37cab4c3fe74a4f86bcc25dc0def802f
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 014b2def2097..6754e8c09c77 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       hustlerone
       yvnth
+      samiser
     ];
     platforms = lib.platforms.linux;
   };
