From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librewolf-unwrapped: unmark as vulnerable
Date: Thu, 18 Jun 2026 17:40:22 +0000
Message-ID: <533046.patch.4f735796b9bd@nixpkgs.nixlore.dev>
In-Reply-To: <533046@nixpkgs.nixlore.dev>
References: <533046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533046/commits/4f735796b9bd3e47936690fcfc912036c3d90a2c
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index 17f48922cbca..22f0a83077c9 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -43,9 +43,6 @@ in
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "librewolf";
-    knownVulnerabilities = [
-      "librewolf lacks an active committer in nixpkgs, consider using an alternative"
-    ];
   };
   tests = { inherit (nixosTests) librewolf; };
   updateScript = callPackage ./update.nix {
