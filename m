From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regex-tui: 0.7.0 -> 0.8.0
Date: Thu, 05 Nov 2026 22:22:55 +0000
Message-ID: <583803.patch.ff0ecdff757a@nixpkgs.nixlore.dev>
In-Reply-To: <583803@nixpkgs.nixlore.dev>
References: <583803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583803/commits/ff0ecdff757a80807ceac0086b28d57fa03b1218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regex-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regex-tui/package.nix b/pkgs/by-name/re/regex-tui/package.nix
index dc8fc40459be..b8bd8c7b6fca 100644
--- a/pkgs/by-name/re/regex-tui/package.nix
+++ b/pkgs/by-name/re/regex-tui/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "regex-tui";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "vitor-mariano";
     repo = "regex-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bOm3+j53n2dbgklcISUgSA8AhURjaK/QBGlge56SGfw=";
+    hash = "sha256-MDRLcfGruBzFn2tkHNhDe3Ma0Sdodp+aG25BWKzjVPw=";
   };
 
-  vendorHash = "sha256-roio+b3SLO36owTXkPazYwzWF9aWjiaUhggjm6S70Jw=";
+  vendorHash = "sha256-tUc2zVdLvxTm68OCXbVYD5+SCkgbNVb1FP17NWmgtH4=";
 
   ldflags = [
     "-s"
