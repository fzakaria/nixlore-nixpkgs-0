From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_28: 28.2 -> 28.3
Date: Thu, 11 Dec 2025 00:21:33 +0000
Message-ID: <469757.patch.4bb7016587d8@nixpkgs.nixlore.dev>
In-Reply-To: <469757@nixpkgs.nixlore.dev>
References: <469757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469757/commits/4bb7016587d8815c25d9596e9fae516e31ebde05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.3
New: https://www.erlang.org/news/182
(cherry picked from commit cdebe056990f2a9bf7e07caf073405b1ec82d085)
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index 350638bb6e89..cf4d54fd85a1 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "28.2";
-  hash = "sha256-59IUTZrjDqmz3qVQOS3Ni35fD6TzosPnRSMsuR6vF4k=";
+  version = "28.3";
+  hash = "sha256-Kn6JYy7EIiBT2pTfh8S9uHCsLS9EZlv3NBFxbYmHXJA=";
 }
