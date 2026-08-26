From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.setupHook: enable structuredAttrs
Date: Wed, 26 Aug 2026 19:00:45 +0000
Message-ID: <556806.patch.4deac8ebd87b@nixpkgs.nixlore.dev>
In-Reply-To: <556806@nixpkgs.nixlore.dev>
References: <556806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556806/commits/4deac8ebd87b4a10f5d60f209a54ae91dae034e9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/setup-hook.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/setup-hook.nix b/pkgs/development/interpreters/python/setup-hook.nix
index 6f1933aaa25d..5c146d84d0f0 100644
--- a/pkgs/development/interpreters/python/setup-hook.nix
+++ b/pkgs/development/interpreters/python/setup-hook.nix
@@ -13,6 +13,7 @@ in
 runCommand "python-setup-hook.sh"
   {
     strictDeps = true;
+    __structuredAttrs = true;
   }
   ''
     cp ${hook} $out
