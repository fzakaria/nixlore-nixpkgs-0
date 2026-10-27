From: "Hannes Graf" <misterhannes@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: expose frontend as top-level to trigger build
Date: Tue, 27 Oct 2026 15:03:11 +0000
Message-ID: <579682.patch.8037125521f4@nixpkgs.nixlore.dev>
In-Reply-To: <579682@nixpkgs.nixlore.dev>
References: <579682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579682/commits/8037125521f4d9079fd832193cdf89b38688456f
X-GitHub-Login: caldetas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient-frontend/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradient-frontend/package.nix

diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
new file mode 100644
index 000000000000..9fd5ff2c4eb2
--- /dev/null
+++ b/pkgs/by-name/gr/gradient-frontend/package.nix
@@ -0,0 +1,5 @@
+{ callPackage, gradient }:
+
+callPackage ../gradient/frontend.nix {
+  inherit gradient;
+}
