From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slack-term: use tag instead of rev
Date: Sat, 01 Aug 2026 21:57:39 +0000
Message-ID: <548235.patch.da86323a0594@nixpkgs.nixlore.dev>
In-Reply-To: <548235@nixpkgs.nixlore.dev>
References: <548235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548235/commits/da86323a0594762ec496572c41151f904a0ce444
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack-term/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slack-term/package.nix b/pkgs/by-name/sl/slack-term/package.nix
index a3c6f734b62e..08c2493db1f6 100644
--- a/pkgs/by-name/sl/slack-term/package.nix
+++ b/pkgs/by-name/sl/slack-term/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jpbruinsslot";
     repo = "slack-term";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "1fbq7bdhy70hlkklppimgdjamnk0v059pg73xm9ax1f4616ki1m6";
   };
   vendorHash = null;
