From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-toml: enable structuredAttrs
Date: Mon, 16 Nov 2026 10:40:13 +0000
Message-ID: <588962.patch.fc557fc9013b@nixpkgs.nixlore.dev>
In-Reply-To: <588962@nixpkgs.nixlore.dev>
References: <588962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588962/commits/fc557fc9013b9427bcd81a0aa6bf8b666892b90e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-toml/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/go-toml/package.nix b/pkgs/by-name/go/go-toml/package.nix
index b07fcb035ae9..f98370e90425 100644
--- a/pkgs/by-name/go/go-toml/package.nix
+++ b/pkgs/by-name/go/go-toml/package.nix
@@ -10,6 +10,8 @@ buildGoModule {
   pname = "go-toml";
   inherit version;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "pelletier";
     repo = "go-toml";
