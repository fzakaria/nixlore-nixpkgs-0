From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beam28Packages.erlang: 28.5.0.3 -> 28.5.0.4
Date: Tue, 28 Jul 2026 00:36:19 +0000
Message-ID: <546501.patch.73991ecc10da@nixpkgs.nixlore.dev>
In-Reply-To: <546501@nixpkgs.nixlore.dev>
References: <546501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546501/commits/73991ecc10da26b571e476e0f3ba56aa36278c42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.4
(cherry picked from commit 38ea49bce7cb67e4b635434dadb6bb032b84340e)
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index a407d86a72c2..b63902e909eb 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "28.5.0.3";
-  hash = "sha256-OCKR5lryM/jnFFB3hMpud4gQAzPISfK1d0spVXvj358=";
+  version = "28.5.0.4";
+  hash = "sha256-mMzRMGBlv385suCvkrOgMgPLee6/j70DwdqRVrBRP+Y=";
 }
