From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/piper: fix cuda option reference
Date: Wed, 17 Sep 2025 10:14:03 +0000
Message-ID: <443697.patch.5470198ddeb7@nixpkgs.nixlore.dev>
In-Reply-To: <443697@nixpkgs.nixlore.dev>
References: <443697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443697/commits/5470198ddeb7f90949f9c98f81b68b163765f3f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #443686
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index b332c34bd926..250d46c76bbd 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -175,7 +175,7 @@ in
               ++ lib.optionals options.streaming [
                 "--streaming"
               ]
-              ++ lib.optionals options.cuda [
+              ++ lib.optionals options.useCUDA [
                 "--use-cuda"
               ]
               ++ options.extraArgs
