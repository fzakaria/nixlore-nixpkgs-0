From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: enable strictDeps, __structuredAttrs
Date: Mon, 30 Nov 2026 19:00:14 +0000
Message-ID: <595724.patch.8eebe7cd71ad@nixpkgs.nixlore.dev>
In-Reply-To: <595724@nixpkgs.nixlore.dev>
References: <595724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595724/commits/8eebe7cd71ad44e737a4fa323a19ef4174438487
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libredirect/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index a8102b2861d9..93945fa403e6 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -87,6 +87,9 @@ else
     # existing ones do not have the intended effect.
     dontStrip = true;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     installPhase = ''
       runHook preInstall
 
