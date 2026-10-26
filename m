From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermostLatest: 11.11.1 -> 11.11.3
Date: Mon, 26 Oct 2026 09:31:56 +0000
Message-ID: <579156.patch.b99314c82006@nixpkgs.nixlore.dev>
In-Reply-To: <579156@nixpkgs.nixlore.dev>
References: <579156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579156/commits/b99314c8200646d53a434d1eabd4e2033cd475dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermostLatest/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
index 41f5bf428e6d..ac369a6d3c50 100644
--- a/pkgs/by-name/ma/mattermostLatest/package.nix
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -15,10 +15,10 @@ mattermost.override (
       # and make sure the version regex is up to date here.
       # Ensure you also check ../mattermost/package.nix for ESR releases.
       regex = "^v(11\\.[0-9]+\\.[0-9]+)$";
-      version = "11.11.1";
-      srcHash = "sha256-kbupWQe7pN9D01gpPcuc6sPfElcQZMZ39JClHqoaNG0=";
-      vendorHash = "sha256-qSU9pRoyv1c50+hc1a9qSAu7BOKGkRSuyn+G1PbNkmw=";
-      npmDepsHash = "sha256-dB1+Idlnn+A/OIDPZtz8LlNyZM4K4AT20Ul/ndZcvL0=";
+      version = "11.11.3";
+      srcHash = "sha256-OAo4ghcio/gAscHm33TwK3a2wk5BM4uLTbSZT7LiN3k=";
+      vendorHash = "sha256-/ffib81EbvQmgsRXEBKb9agZl4HyEPgaBnrEgn/zJc0=";
+      npmDepsHash = "sha256-GTj6kRH5nT80JpVCLQJSKE7ef8ct17jjeWC6Sexw/1w=";
       autoUpdate = ./package.nix;
     };
   }
