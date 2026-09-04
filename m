From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linkding: add iedame as maintainer
Date: Fri, 04 Sep 2026 22:16:57 +0000
Message-ID: <560023.patch.c7825f61209b@nixpkgs.nixlore.dev>
In-Reply-To: <560023@nixpkgs.nixlore.dev>
References: <560023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560023/commits/c7825f61209b3570bdf88f013ee63a9d8c9db077
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkding/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
index 188700c366f4..6b655d2a87ef 100644
--- a/pkgs/by-name/li/linkding/package.nix
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -294,6 +294,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/sissbruecker/linkding/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      iedame
       squat
     ];
     platforms = lib.platforms.linux;
