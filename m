From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castsponsorskip: set meta.mainProgram
Date: Fri, 26 Jun 2026 15:30:12 +0000
Message-ID: <535708.patch.9d1cd592dbe3@nixpkgs.nixlore.dev>
In-Reply-To: <535708@nixpkgs.nixlore.dev>
References: <535708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535708/commits/9d1cd592dbe3f8eec7ae16958835fd88b0c9e5af
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castsponsorskip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/castsponsorskip/package.nix b/pkgs/by-name/ca/castsponsorskip/package.nix
index 0635a3dfade5..457c3f36e7d4 100644
--- a/pkgs/by-name/ca/castsponsorskip/package.nix
+++ b/pkgs/by-name/ca/castsponsorskip/package.nix
@@ -30,6 +30,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Skip YouTube sponsorships (and sometimes ads) on all local Google Cast devices";
     homepage = "https://github.com/gabe565/CastSponsorSkip";
+    mainProgram = "castsponsorskip";
     changelog = "https://github.com/gabe565/CastSponsorSkip/releases";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
