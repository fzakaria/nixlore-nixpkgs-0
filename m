From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarf-fortress-full: set pname and version
Date: Wed, 18 Feb 2026 08:45:03 +0000
Message-ID: <491676.patch.af5f13bd4657@nixpkgs.nixlore.dev>
In-Reply-To: <491676@nixpkgs.nixlore.dev>
References: <491676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491676/commits/af5f13bd4657627a3fd910156a7524549769fcd4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/lazy-pack.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/dwarf-fortress/lazy-pack.nix b/pkgs/games/dwarf-fortress/lazy-pack.nix
index 73736d34d9be..f6333355c157 100644
--- a/pkgs/games/dwarf-fortress/lazy-pack.nix
+++ b/pkgs/games/dwarf-fortress/lazy-pack.nix
@@ -47,7 +47,8 @@ let
   mainProgram = if enableDFHack then "dfhack" else "dwarf-fortress";
 in
 buildEnv {
-  name = "dwarf-fortress-full";
+  pname = "dwarf-fortress-full";
+  version = dfVersion;
   paths = [
     (dwarf-fortress.override {
       inherit
