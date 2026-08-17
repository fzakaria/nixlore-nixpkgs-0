From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: assign kubernetes module to NixOS/kubernetes
Date: Mon, 17 Aug 2026 10:27:38 +0000
Message-ID: <553607.patch.4ebe724b4a25@nixpkgs.nixlore.dev>
In-Reply-To: <553607@nixpkgs.nixlore.dev>
References: <553607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553607/commits/4ebe724b4a25680fee470620e8a386272a7fcb77
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 7f54633c4a9b..c6b5ffc6f0b1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -423,6 +423,9 @@ nixos/tests/forgejo.nix               @adamcstephens @bendlas @christoph-heiss @
 /pkgs/test/dotnet                           @corngood
 /doc/languages-frameworks/dotnet.section.md @corngood
 
+# Kubernetes
+/nixos/modules/services/cluster/kubernetes @NixOS/kubernetes
+
 # Node.js
 /pkgs/build-support/node/build-npm-package      @winterqt
 /pkgs/build-support/node/prefetch-npm-deps      @winterqt
