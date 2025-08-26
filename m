From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glitchtip: add missing pyyaml dependency
Date: Tue, 26 Aug 2025 11:50:14 +0000
Message-ID: <437091.patch.04e1b71986e5@nixpkgs.nixlore.dev>
In-Reply-To: <437091@nixpkgs.nixlore.dev>
References: <437091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437091/commits/04e1b71986e5a774d53bd7a7d63d2dfb783e542c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 83fe0368f370..df9dd7448973 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -64,6 +64,9 @@ let
       orjson
       psycopg
       pydantic
+      # undocumented on django-allauth side
+      # https://codeberg.org/allauth/django-allauth/issues/4493
+      pyyaml
       sentry-sdk
       symbolic
       user-agents
