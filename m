From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pygments-style-github: set __structuredAttrs
Date: Sun, 02 Aug 2026 21:27:56 +0000
Message-ID: <548576.patch.2406a5ecd9e5@nixpkgs.nixlore.dev>
In-Reply-To: <548576@nixpkgs.nixlore.dev>
References: <548576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548576/commits/2406a5ecd9e5fcda376178798f3dbe81ec02bf8e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygments-style-github/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygments-style-github/default.nix b/pkgs/development/python-modules/pygments-style-github/default.nix
index 8c6b1803cebd..1140e92e1cb6 100644
--- a/pkgs/development/python-modules/pygments-style-github/default.nix
+++ b/pkgs/development/python-modules/pygments-style-github/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "pygments-style-github";
     inherit (finalAttrs) version;
