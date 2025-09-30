From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] tkey-ssh-agent: Set mainProgram
Date: Tue, 30 Sep 2025 21:31:36 +0000
Message-ID: <447586.patch.d6656540bf60@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/d6656540bf60537c188111ce799973542698c738
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index 2ada4ad71cb6..d4d509098bc9 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
     homepage = "https://tillitis.se/app/tkey-ssh-agent/";
     license = licenses.gpl2;
     maintainers = with maintainers; [ bbigras ];
+    mainProgram = "tkey-ssh-agent";
     platforms = platforms.all;
   };
 }
