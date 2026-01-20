From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/acme: fix typo in documentation
Date: Tue, 20 Jan 2026 08:45:22 +0000
Message-ID: <481888.patch.014d5dd8f1ba@nixpkgs.nixlore.dev>
In-Reply-To: <481888@nixpkgs.nixlore.dev>
References: <481888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481888/commits/014d5dd8f1ba879ca4049ebae09c909486c33815
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
index f976f28db552..af94d3390486 100644
--- a/nixos/modules/security/acme/default.md
+++ b/nixos/modules/security/acme/default.md
@@ -377,7 +377,7 @@ systemd-tmpfiles --create
 systemctl start acme-example.com.service
 ```
 
-## Ensuring dependencies for services that need to be reloaded when a certificate challenges {#module-security-acme-reload-dependencies}
+## Ensuring dependencies for services that need to be reloaded when a certificate changes {#module-security-acme-reload-dependencies}
 
 Services that depend on ACME certificates and need to be reloaded can use one of two approaches to reload upon successfull certificate acquisition or renewal:
 
