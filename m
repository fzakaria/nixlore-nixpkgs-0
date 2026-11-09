From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] ell: enable strictDeps
Date: Mon, 09 Nov 2026 16:53:12 +0000
Message-ID: <585575.patch.eb94a6435b5a@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/eb94a6435b5a0594b8baab988b5510fc0d240ab5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/ell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/ell/package.nix b/pkgs/by-name/el/ell/package.nix
index a99dcc2abdad..2890f59dbc36 100644
--- a/pkgs/by-name/el/ell/package.nix
+++ b/pkgs/by-name/el/ell/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     sysctl
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   # Runs multiple dbus instances on the same port failing the bind.
