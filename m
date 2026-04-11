From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermostLatest: 11.5.1 -> 11.4.3
Date: Sat, 11 Apr 2026 21:25:34 +0000
Message-ID: <509091.patch.0ccee854610e@nixpkgs.nixlore.dev>
In-Reply-To: <509091@nixpkgs.nixlore.dev>
References: <509091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509091/commits/0ccee854610e693d29ea84e9e9fa7c10092e4d46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermostLatest/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
index 138b7df0cfdf..9ab7f9648870 100644
--- a/pkgs/by-name/ma/mattermostLatest/package.nix
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -13,10 +13,10 @@ mattermost.override (
       # and make sure the version regex is up to date here.
       # Ensure you also check ../mattermost/package.nix for ESR releases.
       regex = "^v(11\\.[0-9]+\\.[0-9]+)$";
-      version = "11.5.1";
-      srcHash = "sha256-3ij6JYGectkAYc2z6caD3L0NUP1UJJ6QaR2qLcTWXoI=";
-      vendorHash = "sha256-ao8jWfrzMTs9JJokaGH0kuoZ0d3VnIDGc5uDN2hCrhk=";
-      npmDepsHash = "sha256-r7iq1pCAJjFyspZBdeNWe00W7A3l73PGC6rrsZ7O6Uw=";
+      version = "11.4.3";
+      srcHash = "sha256-XlkPGD86i5wN1cY1pM4mvwkUQCAtd3HzyiEhCm5blwc=";
+      vendorHash = "sha256-sufyiIvtdnRLBTh0/FOp1J4ZjRVTjZBcCy40QtVfeQc=";
+      npmDepsHash = "sha256-MrFV87WslmFxil9zW5JmoT5psM0GAJvmDK3WfkxpoUo=";
       lockfileOverlay = ''
         unlock(.; "@floating-ui/react"; "channels/node_modules/@floating-ui/react")
       '';
