From: "samfundev" <samdinner@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: fix auto update url
Date: Thu, 01 Jan 2026 02:08:20 +0000
Message-ID: <475766.patch.20319fa17b0c@nixpkgs.nixlore.dev>
In-Reply-To: <475766@nixpkgs.nixlore.dev>
References: <475766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475766/commits/20319fa17b0c3381d9314d85065e7334fd385231
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 93c690aa8698..e0f247491023 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -181,7 +181,7 @@ buildDotnetModule (finalAttrs: {
         "--subpackage"
         "frontend"
         "--url"
-        "https://github.com/futo-org/Grayjay.Desktop"
+        "https://gitlab.futo.org/api/v4/projects/videostreaming%2FGrayjay%2EDesktop/repository/archive.tar.gz?sha=refs%2Ftags%2F10"
       ];
     })
     (finalAttrs.passthru.fetch-deps)
