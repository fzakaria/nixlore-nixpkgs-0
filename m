From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docuseal: update `extraConfig` docs with link to upstream documentation
Date: Fri, 29 May 2026 23:50:18 +0000
Message-ID: <525777.patch.ebbe530dcd4c@nixpkgs.nixlore.dev>
In-Reply-To: <525777@nixpkgs.nixlore.dev>
References: <525777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525777/commits/ebbe530dcd4c07493930b9e840be4aee5298cdbf
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to find this page, I thought it would be nice to save
others some time.
---
 nixos/modules/services/web-apps/docuseal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
index 64467666df18..d0a468f53a14 100644
--- a/nixos/modules/services/web-apps/docuseal.nix
+++ b/nixos/modules/services/web-apps/docuseal.nix
@@ -56,6 +56,8 @@ in
       default = { };
       description = ''
         Extra environment variables to pass to DocuSeal services.
+
+        Refer to <https://www.docuseal.com/docs/configuring-docuseal-via-environment-variables>.
       '';
     };
 
