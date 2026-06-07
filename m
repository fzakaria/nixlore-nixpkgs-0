From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] acme-sh: add miniharinn as maintainer
Date: Sun, 07 Jun 2026 13:24:56 +0000
Message-ID: <529131.patch.e0014c229641@nixpkgs.nixlore.dev>
In-Reply-To: <529131@nixpkgs.nixlore.dev>
References: <529131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529131/commits/e0014c22964187453fbdc0b5726b6b840e97ffe6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-sh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ac/acme-sh/package.nix b/pkgs/by-name/ac/acme-sh/package.nix
index 25d059324e1d..0b7260e51ee5 100644
--- a/pkgs/by-name/ac/acme-sh/package.nix
+++ b/pkgs/by-name/ac/acme-sh/package.nix
@@ -76,5 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     inherit (coreutils.meta) platforms;
     mainProgram = "acme.sh";
+    maintainers = with lib.maintainers; [ miniharinn ];
   };
 })
