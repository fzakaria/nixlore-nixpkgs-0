From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] music-assistant: fix typo
Date: Fri, 27 Mar 2026 03:07:52 +0000
Message-ID: <503933.patch.d49719d8195d@nixpkgs.nixlore.dev>
In-Reply-To: <503933@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933/commits/d49719d8195db9064ce04da06b0b090ab14d7a2b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/update-providers.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index cf581050e43c..c464fc1cd5b1 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -222,7 +222,7 @@ async def resolve_providers(manifests) -> Set:
 
             version = await get_package_version(attr)
             if version not in requirement.specifier:
-                errors.append(f"{requirement} not satisifed by version {version}")
+                errors.append(f"{requirement} not satisfied by version {version}")
         providers.add(provider)
     if errors:
         print("\n - ", end="")
