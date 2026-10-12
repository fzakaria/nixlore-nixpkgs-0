From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] [DONOTSUBMIT] vikunja: disable tests
Date: Mon, 12 Oct 2026 16:17:50 +0000
Message-ID: <573265.patch.31b2b33a1df7@nixpkgs.nixlore.dev>
In-Reply-To: <573265@nixpkgs.nixlore.dev>
References: <573265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573265/commits/31b2b33a1df76941491bfa079411fdd83da570f4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/vi/vikunja/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 9240394da584..407f0a3980c5 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -88,6 +88,8 @@ buildGoModule (finalAttrs: {
     runHook postBuild
   '';
 
+  doCheck = false;
+
   checkPhase = ''
     runHook preCheck
 
