From: "Drew Davis" <drew@typeparameter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oh-my-zsh: add typeparameter as maintainer
Date: Fri, 27 Nov 2026 02:02:31 +0000
Message-ID: <593940.patch.53ad050c6b71@nixpkgs.nixlore.dev>
In-Reply-To: <593940@nixpkgs.nixlore.dev>
References: <593940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593940/commits/53ad050c6b71712ef7e16fde667d00865c7c0fb5
X-GitHub-Login: typeparameter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-zsh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oh/oh-my-zsh/package.nix b/pkgs/by-name/oh/oh-my-zsh/package.nix
index 259211525c66..e353fa7628c6 100644
--- a/pkgs/by-name/oh/oh-my-zsh/package.nix
+++ b/pkgs/by-name/oh/oh-my-zsh/package.nix
@@ -130,5 +130,6 @@ stdenv.mkDerivation rec {
     homepage = "https://ohmyz.sh/";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ typeparameter ];
   };
 }
