From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] prefetch-npm-deps: Fix isahc `default-features` 2024 warning
Date: Tue, 02 Dec 2025 15:30:09 +0000
Message-ID: <467166.patch.ca4684c9a37b@nixpkgs.nixlore.dev>
In-Reply-To: <467166@nixpkgs.nixlore.dev>
References: <467166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467166/commits/ca4684c9a37b769224b480942a5432b4e30cdfb6
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/prefetch-npm-deps/Cargo.toml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml b/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml
index dcb7e28a49dd..976d7c68c26e 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml
+++ b/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml
@@ -11,7 +11,7 @@ backoff = "0.4.0"
 data-encoding = "2.5.0"
 digest = "0.10.7"
 env_logger = "0.11.3"
-isahc = { version = "1.7.2", default_features = false }
+isahc = { version = "1.7.2", default-features = false }
 log = "0.4.21"
 nix-nar = "0.3.0"
 rayon = "1.10.0"
