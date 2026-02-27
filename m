From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] devpi-server: migrate to pkgs/by-name
Date: Fri, 27 Feb 2026 19:15:41 +0000
Message-ID: <494912.patch.5297ac441836@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912/commits/5297ac441836fc8f1bb81e11ae7082b64dcc2ce0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devpi-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/by-name/de/devpi-server/package.nix

diff --git a/pkgs/by-name/de/devpi-server/package.nix b/pkgs/by-name/de/devpi-server/package.nix
new file mode 100644
index 000000000000..b96d19abebf7
--- /dev/null
+++ b/pkgs/by-name/de/devpi-server/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication devpi-server
