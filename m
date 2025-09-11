From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datamodel-code-generator: init
Date: Thu, 11 Sep 2025 09:11:42 +0000
Message-ID: <442000.patch.8f27aeccb5d6@nixpkgs.nixlore.dev>
In-Reply-To: <442000@nixpkgs.nixlore.dev>
References: <442000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442000/commits/8f27aeccb5d6f544249c65b5185c880888f08d67
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datamodel-code-generator/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/da/datamodel-code-generator/package.nix

diff --git a/pkgs/by-name/da/datamodel-code-generator/package.nix b/pkgs/by-name/da/datamodel-code-generator/package.nix
new file mode 100644
index 000000000000..4e62cc8b2724
--- /dev/null
+++ b/pkgs/by-name/da/datamodel-code-generator/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication datamodel-code-generator
