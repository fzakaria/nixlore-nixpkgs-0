From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart: Allow AF_UNIX address family for journal tracer
Date: Fri, 29 May 2026 14:01:31 +0000
Message-ID: <525587.patch.546e8cadacce@nixpkgs.nixlore.dev>
In-Reply-To: <525587@nixpkgs.nixlore.dev>
References: <525587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525587/commits/546e8cadaccedd0e683b8b89af13cf97bdee7fdf
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
