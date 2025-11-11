From: "Oughie" <123173954+Oughie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clock-rs: 0.1.216 -> 0.1.31
Date: Tue, 11 Nov 2025 20:17:49 +0000
Message-ID: <460759.patch.1bc05ffd7593@nixpkgs.nixlore.dev>
In-Reply-To: <460759@nixpkgs.nixlore.dev>
References: <460759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460759/commits/1bc05ffd7593d48d08aefcd1452369c549f6a08e
X-GitHub-Login: Oughie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clock-rs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
index 579c183b8489..489ba20b1f28 100644
--- a/pkgs/by-name/cl/clock-rs/package.nix
+++ b/pkgs/by-name/cl/clock-rs/package.nix
@@ -12,10 +12,10 @@ rustPlatform.buildRustPackage rec {
     owner = "Oughie";
     repo = "clock-rs";
     tag = "v${version}";
-    sha256 = "sha256-sSofMZThR025O2J4PnOMWVEuBt/+oZ01yDAQAijca0A=";
+    sha256 = "sha256-cyqfpmSkAZMLKYEHOXHDoIZJSpMLR/Rft/+o7FGqNOQ=";
   };
 
-  cargoHash = "sha256-7gpD7aAma9Ye7sxqm1wGekcovXxdd11XOMf7fKWZrcA=";
+  cargoHash = "sha256-oOFuNik7z8G2Ig8D8YL0zmnW4abE8aDZbG2ulpGdb7s=";
 
   meta = {
     description = "Modern, digital clock that effortlessly runs in your terminal";
