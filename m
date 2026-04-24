From: "Bastian Asmussen" <bastian@asmussen.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromCodeberg: use fetchFromForgejo
Date: Fri, 24 Apr 2026 12:53:27 +0000
Message-ID: <513072.patch.dee51361c1a5@nixpkgs.nixlore.dev>
In-Reply-To: <513072@nixpkgs.nixlore.dev>
References: <513072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513072/commits/dee51361c1a5eee541040e2aa9ae29147a389eb4
X-GitHub-Login: BastianAsmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchcodeberg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchcodeberg/default.nix b/pkgs/build-support/fetchcodeberg/default.nix
index 4277e5a5613c..d4a66b151df6 100644
--- a/pkgs/build-support/fetchcodeberg/default.nix
+++ b/pkgs/build-support/fetchcodeberg/default.nix
@@ -1,2 +1,2 @@
-{ lib, fetchFromGitea }:
-lib.makeOverridable (args: fetchFromGitea ({ domain = "codeberg.org"; } // args))
+{ lib, fetchFromForgejo }:
+lib.makeOverridable (args: fetchFromForgejo ({ domain = "codeberg.org"; } // args))
