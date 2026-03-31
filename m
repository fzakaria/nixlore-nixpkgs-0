From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.conjure: unbreak require check hook
Date: Tue, 31 Mar 2026 19:58:17 +0000
Message-ID: <505438.patch.3b78082f9ce8@nixpkgs.nixlore.dev>
In-Reply-To: <505438@nixpkgs.nixlore.dev>
References: <505438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505438/commits/3b78082f9ce8647c4439f5f1c300eb4a007dcd61
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 50e79527dd73..c8885bfbfba7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -871,6 +871,7 @@ assertNoAdditions {
       "conjure-spec.client.fennel.nfnl_spec"
       "conjure-spec.client.guile.socket_spec"
       "conjure-spec.client.scheme.stdio_spec"
+      "conjure-spec.process_spec"
       # No parser for fennel
       "conjure.client.fennel.def-str-util"
     ];
