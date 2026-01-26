From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] impacket: drop unneeded python input
Date: Mon, 26 Jan 2026 04:05:57 +0000
Message-ID: <483866.patch.a3fd0f5c5aad@nixpkgs.nixlore.dev>
In-Reply-To: <483866@nixpkgs.nixlore.dev>
References: <483866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483866/commits/a3fd0f5c5aad4dfa9b497edf96f1f462033283d2
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/impacket/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index 3c89567959c7..4aca3c0794f0 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -11,7 +11,6 @@
   pyasn1-modules,
   pycryptodomex,
   pyopenssl,
-  python,
   setuptools,
   pytestCheckHook,
   six,
