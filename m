From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] animdl: open up platforms
Date: Wed, 22 Oct 2025 17:57:32 +0000
Message-ID: <454624.patch.68c01a5d5a80@nixpkgs.nixlore.dev>
In-Reply-To: <454624@nixpkgs.nixlore.dev>
References: <454624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454624/commits/68c01a5d5a80d79b97545403e161bade37288bce
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animdl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/animdl/package.nix b/pkgs/by-name/an/animdl/package.nix
index 751c4b394dea..99dc42e8e962 100644
--- a/pkgs/by-name/an/animdl/package.nix
+++ b/pkgs/by-name/an/animdl/package.nix
@@ -62,6 +62,5 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3Only;
     mainProgram = "animdl";
     maintainers = with lib.maintainers; [ passivelemon ];
-    platforms = [ "x86_64-linux" ];
   };
 }
