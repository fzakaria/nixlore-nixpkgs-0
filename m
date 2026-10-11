From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tochd: disable nixpkgs-update
Date: Sun, 11 Oct 2026 18:42:40 +0000
Message-ID: <572915.patch.5ba5bbb9550d@nixpkgs.nixlore.dev>
In-Reply-To: <572915@nixpkgs.nixlore.dev>
References: <572915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572915/commits/5ba5bbb9550d6666d82ffa8cdc9748171dcdf4ad
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tochd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tochd/package.nix b/pkgs/by-name/to/tochd/package.nix
index fb9529483f0e..8f8a53408d19 100644
--- a/pkgs/by-name/to/tochd/package.nix
+++ b/pkgs/by-name/to/tochd/package.nix
@@ -11,6 +11,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.13-unstable-2024-06-08";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "thingsiplay";
     repo = "tochd";
