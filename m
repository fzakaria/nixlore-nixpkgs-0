From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: update rust-ini
Date: Tue, 03 Mar 2026 09:49:52 +0000
Message-ID: <496161.patch.51a296f20fea@nixpkgs.nixlore.dev>
In-Reply-To: <496161@nixpkgs.nixlore.dev>
References: <496161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496161/commits/51a296f20fea4b8c4e755b2efba5ba82baa51c7d
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml
index 364c0f625ffb..eaf057efdab6 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/Cargo.toml
@@ -19,7 +19,7 @@ libsystemd = "0.7.2"
 log = "0.4.21"
 nix = { version = "0.31.1", features = ["fs", "signal"] }
 regex = "1.12.3"
-rust-ini = { version = "0.21.2", features = ["inline-comment"] }
+rust-ini = { version = "0.21.3", features = ["inline-comment"] }
 syslog = "7.0.0"
 
 [build-dependencies]
