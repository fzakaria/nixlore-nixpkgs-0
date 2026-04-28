From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] plover_4: init referencing python3Packages.plover_4
Date: Tue, 28 Apr 2026 16:37:29 +0000
Message-ID: <514463.patch.96bb97ed89de@nixpkgs.nixlore.dev>
In-Reply-To: <514463@nixpkgs.nixlore.dev>
References: <514463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514463/commits/96bb97ed89de29c004f4fa614836cb37d0645a16
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 318747e3c22fa4af72a9dba4804db36b71814022)
---
 pkgs/by-name/pl/plover_4/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/pl/plover_4/package.nix

diff --git a/pkgs/by-name/pl/plover_4/package.nix b/pkgs/by-name/pl/plover_4/package.nix
new file mode 100644
index 000000000000..eed2b2361775
--- /dev/null
+++ b/pkgs/by-name/pl/plover_4/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.plover_4
