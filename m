From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] sord: enable strictDeps
Date: Mon, 09 Nov 2026 16:53:18 +0000
Message-ID: <585575.patch.9f12c534dec6@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/9f12c534dec61323643ec352923ca29ed61ae013
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sord/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/sord/package.nix b/pkgs/by-name/so/sord/package.nix
index 1d70c20a38ce..26ac8d066c10 100644
--- a/pkgs/by-name/so/sord/package.nix
+++ b/pkgs/by-name/so/sord/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     zix
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   meta = {
