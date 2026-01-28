From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: add `logger` and `wall` on Darwin
Date: Wed, 28 Jan 2026 00:17:49 +0000
Message-ID: <484580.patch.aee3098ea8b9@nixpkgs.nixlore.dev>
In-Reply-To: <484580@nixpkgs.nixlore.dev>
References: <484580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484580/commits/aee3098ea8b95984224932c37a82aa7b0a852880
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unixtools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 4aea1b23e347..1d93417d23a6 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -160,6 +160,7 @@ let
     };
     logger = {
       linux = pkgs.util-linux;
+      darwin = pkgs.darwin.remote_cmds;
     };
     more = {
       linux = pkgs.util-linux;
@@ -243,6 +244,7 @@ let
     };
     wall = {
       linux = pkgs.util-linux;
+      darwin = pkgs.darwin.remote_cmds;
     };
     watch = {
       linux = pkgs.procps;
