From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cogitator: use checkFlags instead of checkFlagsArray
Date: Fri, 09 Oct 2026 12:13:02 +0000
Message-ID: <572105.patch.7cce5fb1909b@nixpkgs.nixlore.dev>
In-Reply-To: <572105@nixpkgs.nixlore.dev>
References: <572105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572105/commits/7cce5fb1909b12ad59f410bebc626e8b30169480
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cogitator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cogitator/package.nix b/pkgs/by-name/co/cogitator/package.nix
index d9fef39b7a5a..87029485cba0 100644
--- a/pkgs/by-name/co/cogitator/package.nix
+++ b/pkgs/by-name/co/cogitator/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  checkFlagsArray = [
+  checkFlags = [
     # Tests are broken
     "--skip=proxy_guard::tests::relative_uri_no_host_header_falls_back_to_tunnel_host"
     "--skip=spider::tests::audit_html_flags_potential_token_leak_without_panicking"
