From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beam27Packages.erlang: 27.3.4.18 -> 27.3.4.19
Date: Wed, 14 Oct 2026 20:12:39 +0000
Message-ID: <574130.patch.c2e899721791@nixpkgs.nixlore.dev>
In-Reply-To: <574130@nixpkgs.nixlore.dev>
References: <574130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574130/commits/c2e8997217914610590c8f47bad544be9cd03287
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.19
(cherry picked from commit 7dd77577e1645f1055d3ffdd4843f758fe030037)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index 5ae686415e80..aa78964c03c2 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "27.3.4.18";
-  hash = "sha256-KEnZ9UL/yOERn+CjTk+7tu0yR4RHwYwJOhnDj5nKfFs=";
+  version = "27.3.4.19";
+  hash = "sha256-C063keymnQ43LN0AOyG9CsiVCoaitgXHG1hhvM2iTvo=";
 }
