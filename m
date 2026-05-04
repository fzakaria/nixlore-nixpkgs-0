From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] haskellPackages.hs-opentelemetry-api: jailbreak
Date: Mon, 04 May 2026 09:24:26 +0000
Message-ID: <516396.patch.eca7764bd425@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/eca7764bd42578071e03c8e5b13382d8dc4cf207
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c8a7b1611737..968b7c36d34c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2986,6 +2986,9 @@ with haskellLib;
   # Too strict bounds on hspec < 2.11
   fuzzyset_0_2_4 = doJailbreak super.fuzzyset_0_2_4;
 
+  # 2026-04-27 too strict bounds on thread-utils-context < 0.4
+  # https://github.com/iand675/hs-opentelemetry/issues/218
+  hs-opentelemetry-api = doJailbreak super.hs-opentelemetry-api;
   # The following all have too strict bounds on hs-opentelemtry-api < 0.3
   # https://github.com/iand675/hs-opentelemetry/issues/203
   hs-opentelemetry-exporter-handle = doJailbreak super.hs-opentelemetry-exporter-handle;
