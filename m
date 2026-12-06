From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updatecli: enable structuredAttrs
Date: Sun, 06 Dec 2026 00:13:06 +0000
Message-ID: <598140.patch.5066fdd52502@nixpkgs.nixlore.dev>
In-Reply-To: <598140@nixpkgs.nixlore.dev>
References: <598140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598140/commits/5066fdd52502bd94dcfa2ef46efb19282b180202
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updatecli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index 164e75bbe3fc..394d141b0482 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -57,6 +57,8 @@ buildGoLatestModule (finalAttrs: {
     installManPage updatecli.1
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Declarative Dependency Management tool";
     longDescription = ''
