From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cups: enable `__structuredAttrs`
Date: Tue, 28 Apr 2026 10:25:14 +0000
Message-ID: <514379.patch.fc3d40744435@nixpkgs.nixlore.dev>
In-Reply-To: <514379@nixpkgs.nixlore.dev>
References: <514379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514379/commits/fc3d40744435510b2538f0c98d17892fbbbd510d
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index eb2d370038a5..73330325f966 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AzlYcgS0+UKN0FkuswHewL+epuqNzl2WkNVr5YWrqS0=";
   };
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "lib"
