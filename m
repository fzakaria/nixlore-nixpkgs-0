From: "Ivan Kovalev" <ivan4kovalev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/cloudflare-ddns: fix module description
Date: Sat, 22 Nov 2025 11:49:04 +0000
Message-ID: <463976.patch.15e8c15c75c1@nixpkgs.nixlore.dev>
In-Reply-To: <463976@nixpkgs.nixlore.dev>
References: <463976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463976/commits/15e8c15c75c19424927d58fc07c9b1cbec656550
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-ddns.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
index dce267cce03b..438794dc5dd7 100644
--- a/nixos/modules/services/networking/cloudflare-ddns.nix
+++ b/nixos/modules/services/networking/cloudflare-ddns.nix
@@ -22,9 +22,8 @@ in
       description = ''
         Path to a file containing the Cloudflare API authentication token.
         The file content should be in the format `CLOUDFLARE_API_TOKEN=YOUR_SECRET_TOKEN`.
-        The service user `${cfg.user}` needs read access to this file.
+        The service user needs read access to this file.
         Ensure permissions are secure (e.g., `0400` or `0440`) and ownership is appropriate
-        (e.g., `owner = root`, `group = ${cfg.group}`).
         Using `CLOUDFLARE_API_TOKEN` is preferred over the deprecated `CF_API_TOKEN`.
       '';
       example = "/run/secrets/cloudflare-ddns-token";
