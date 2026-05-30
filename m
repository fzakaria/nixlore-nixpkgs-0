From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart: Allow AF_UNIX address family for journal tracer
Date: Sat, 30 May 2026 11:02:30 +0000
Message-ID: <525915.patch.5df5a25ad58e@nixpkgs.nixlore.dev>
In-Reply-To: <525915@nixpkgs.nixlore.dev>
References: <525915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525915/commits/5df5a25ad58e55eb992b648cdecf18e31bb0ad15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 546e8cadaccedd0e683b8b89af13cf97bdee7fdf)
---
 nixos/modules/services/mail/stalwart.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 9dfd5f2e480f..f64f334ee9d4 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -273,6 +273,7 @@ in
           RestrictAddressFamilies = [
             "AF_INET"
             "AF_INET6"
+            "AF_UNIX"
           ];
           RestrictNamespaces = true;
           RestrictRealtime = true;
