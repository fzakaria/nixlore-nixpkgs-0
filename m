From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-to-ntfy: 2026.5.2 -> 2026.9.16
Date: Sun, 20 Sep 2026 09:43:37 +0000
Message-ID: <565185.patch.29f4ac993ddc@nixpkgs.nixlore.dev>
In-Reply-To: <565185@nixpkgs.nixlore.dev>
References: <565185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565185/commits/29f4ac993ddcd6b19c430e6abf81f9e096dd95f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-to-ntfy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
index 1b1c72cf0553..63135ddb6de2 100644
--- a/pkgs/by-name/gr/grafana-to-ntfy/package.nix
+++ b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "grafana-to-ntfy";
-  version = "2026.5.2";
+  version = "2026.9.16";
 
   src = fetchFromGitHub {
     owner = "kittyandrew";
     repo = "grafana-to-ntfy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lbzo/+dQG5u+LfbnhUEL4KDjkod1kCWQ+m2Fsa2VrFo=";
+    hash = "sha256-Vec1YBjxW4aBC/HJDrk0RLRuhQhp4ehFGnV+O+ZkRXg=";
   };
 
-  cargoHash = "sha256-vXicD4jUgaioK09oFBn3BgWDR3bzM7m5KStHr4Wqmfk=";
+  cargoHash = "sha256-UFZ8vLlIzQLmNWbap22l5KBh4DwGDiPPz35iFNhnoUc=";
 
   # No unit tests; all testing is NixOS VM-based integration tests
   doCheck = false;
