From: "Mohammed Sharooq" <89539184+MSharooq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quintom-cursor-theme: fix unstable version scheme
Date: Tue, 10 Nov 2026 07:55:37 +0000
Message-ID: <585979.patch.739ef320bb96@nixpkgs.nixlore.dev>
In-Reply-To: <585979@nixpkgs.nixlore.dev>
References: <585979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585979/commits/739ef320bb96848a17742549a1addfbb6faac9cf
X-GitHub-Login: MSharooq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the required numeric prefix and use the pinned upstream commit date, 2019-10-23. The source revision and hash are unchanged.

Part of #541820.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/qu/quintom-cursor-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quintom-cursor-theme/package.nix b/pkgs/by-name/qu/quintom-cursor-theme/package.nix
index 85ac1c6d7e0f..c25988d9fb48 100644
--- a/pkgs/by-name/qu/quintom-cursor-theme/package.nix
+++ b/pkgs/by-name/qu/quintom-cursor-theme/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "quintom-cursor-theme";
-  version = "unstable-2019-10-24";
+  version = "0-unstable-2019-10-23";
 
   src = fetchFromGitLab {
     owner = "Burning_Cube";
