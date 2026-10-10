From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nar-serve: set the license to Apache-2.0
Date: Sat, 10 Oct 2026 20:30:07 +0000
Message-ID: <572590.patch.6cf5da3702a3@nixpkgs.nixlore.dev>
In-Reply-To: <572590@nixpkgs.nixlore.dev>
References: <572590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572590/commits/6cf5da3702a34c02392932de409365b7778737f0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `LICENSE` file in the source is Apache-2.0, not MIT.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01UtSRxzsgQhNzbA1i1AR8Qk
(cherry picked from commit 790af15258346afbf2ac3347f908b185fc22b172)
---
 pkgs/by-name/na/nar-serve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nar-serve/package.nix b/pkgs/by-name/na/nar-serve/package.nix
index f3120cebec06..7a88f8062bbc 100644
--- a/pkgs/by-name/na/nar-serve/package.nix
+++ b/pkgs/by-name/na/nar-serve/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     description = "Serve NAR file contents via HTTP";
     mainProgram = "nar-serve";
     homepage = "https://github.com/numtide/nar-serve";
-    license = lib.licenses.mit;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       rizary
       zimbatm
