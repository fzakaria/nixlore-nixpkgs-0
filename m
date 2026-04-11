From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-mock: init at 0.3.9
Date: Sat, 11 Apr 2026 21:28:35 +0000
Message-ID: <509092.patch.4fd9fd878f8a@nixpkgs.nixlore.dev>
In-Reply-To: <509092@nixpkgs.nixlore.dev>
References: <509092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509092/commits/4fd9fd878f8a0520167e907555a51e2eabef0ad7
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-mock/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/op/openapi-mock/package.nix

diff --git a/pkgs/by-name/op/openapi-mock/package.nix b/pkgs/by-name/op/openapi-mock/package.nix
new file mode 100644
index 000000000000..f6dd93374ac1
--- /dev/null
+++ b/pkgs/by-name/op/openapi-mock/package.nix
@@ -0,0 +1,17 @@
+{ buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "openapi-mock";
+  version = "0.3.9";
+
+  src = fetchFromGitHub {
+    owner = "muonsoft";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-7u//uwcVV1/EI6Rr3ju7KOwMYt/dXivyvBWIpTaoWZk=";
+  };
+
+  vendorHash = "sha256-KPCRunuCIbBX+YpHgshixmrxM3Ey0LIdEC0Z4CtpQoI=";
+
+  __structuredAttrs = true;
+}
