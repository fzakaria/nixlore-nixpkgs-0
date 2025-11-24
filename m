From: "Tim Windelschmidt" <tim@monogon.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_8: add bash to defaultShellUtils
Date: Mon, 24 Nov 2025 02:28:47 +0000
Message-ID: <464436.patch.effd03edf2fe@nixpkgs.nixlore.dev>
In-Reply-To: <464436@nixpkgs.nixlore.dev>
References: <464436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464436/commits/effd03edf2fe10255a8b4fbc27c8fee00427e502
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of external rules depend on a sh/bash installation,
as example rules_python or rules_go.
---
 pkgs/by-name/ba/bazel_8/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
index 18cbc6cd3190..ba6f07e615de 100644
--- a/pkgs/by-name/ba/bazel_8/package.nix
+++ b/pkgs/by-name/ba/bazel_8/package.nix
@@ -90,6 +90,7 @@ let
       unzip
       which
       zip
+      bash
     ];
   defaultShell = callPackage ./defaultShell.nix { } { inherit defaultShellUtils; };
 
