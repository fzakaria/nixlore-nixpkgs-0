From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] test-thing: init at 0.4.0
Date: Mon, 16 Nov 2026 22:13:38 +0000
Message-ID: <589203.patch.173181a0540e@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203/commits/173181a0540e4814c5b65634288807753d82f122
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/test-thing/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/te/test-thing/package.nix

diff --git a/pkgs/by-name/te/test-thing/package.nix b/pkgs/by-name/te/test-thing/package.nix
new file mode 100644
index 000000000000..dd61502ade94
--- /dev/null
+++ b/pkgs/by-name/te/test-thing/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.test-thing
