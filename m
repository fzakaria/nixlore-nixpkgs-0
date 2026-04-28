From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] plover_5: init referencing python3Packages.plover_5
Date: Tue, 28 Apr 2026 16:37:30 +0000
Message-ID: <514463.patch.1a87dbf18bc8@nixpkgs.nixlore.dev>
In-Reply-To: <514463@nixpkgs.nixlore.dev>
References: <514463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514463/commits/1a87dbf18bc80cbd6949933f4a06cc7096497e14
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2acb5061abf30cd6f0358f07bb0d6da632af4ae)
---
 pkgs/by-name/pl/plover_5/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/pl/plover_5/package.nix

diff --git a/pkgs/by-name/pl/plover_5/package.nix b/pkgs/by-name/pl/plover_5/package.nix
new file mode 100644
index 000000000000..20ecfa171780
--- /dev/null
+++ b/pkgs/by-name/pl/plover_5/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.plover_5
