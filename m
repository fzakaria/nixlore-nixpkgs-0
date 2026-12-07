From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inform7: add iedame to maintainers
Date: Mon, 07 Dec 2026 13:24:03 +0000
Message-ID: <598764.patch.79a36e7b2a2a@nixpkgs.nixlore.dev>
In-Reply-To: <598764@nixpkgs.nixlore.dev>
References: <598764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598764/commits/79a36e7b2a2aef3611b676bd1fcd37573e3fb20a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207132403.Z62LbLmY9BgxEl3LUukJyWD4XcEFje4bKoRp1JFYOoo@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/in/inform7/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
index 34940155b71a..49099dc0fd3b 100644
--- a/pkgs/by-name/in/inform7/package.nix
+++ b/pkgs/by-name/in/inform7/package.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ganelson/inform/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.artistic2;
     mainProgram = "inform7";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.unix;
   };
 })
