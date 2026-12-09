From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerfmt: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:33:25 +0000
Message-ID: <599943.patch.09f3219d239e@nixpkgs.nixlore.dev>
In-Reply-To: <599943@nixpkgs.nixlore.dev>
References: <599943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599943/commits/09f3219d239ed81057646087374353e7d433fbd3
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockerfmt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/dockerfmt/package.nix b/pkgs/by-name/do/dockerfmt/package.nix
index 9d305b9deb61..01fbc7448719 100644
--- a/pkgs/by-name/do/dockerfmt/package.nix
+++ b/pkgs/by-name/do/dockerfmt/package.nix
@@ -40,6 +40,8 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Dockerfile formatter: a modern dockfmt";
     homepage = "https://github.com/reteps/dockerfmt";
