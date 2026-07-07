From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: add GOARCH for big-endian mips64
Date: Tue, 07 Jul 2026 19:53:31 +0000
Message-ID: <539363.patch.7e81743aa6fc@nixpkgs.nixlore.dev>
In-Reply-To: <539363@nixpkgs.nixlore.dev>
References: <539363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539363/commits/7e81743aa6fc659cab13f4fc9b93028a5fe1e3be
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 05da6815ceba..dff15354f955 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -585,6 +585,7 @@ let
               "i686" = "386";
               "loongarch64" = "loong64";
               "mips" = "mips";
+              "mips64" = "mips64";
               "mips64el" = "mips64le";
               "mipsel" = "mipsle";
               "powerpc64" = "ppc64";
