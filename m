From: "Ansh-Sonkusare" <sonkusare.satish12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] compactc: add alias to compact
Date: Sun, 10 May 2026 18:39:53 +0000
Message-ID: <518794.patch.91dfc185215e@nixpkgs.nixlore.dev>
In-Reply-To: <518794@nixpkgs.nixlore.dev>
References: <518794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518794/commits/91dfc185215ef5020cb4550b84bbaad81e0c822f
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403b2b4aa6ed..6f126c47549b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -536,6 +536,7 @@ mapAliases {
   commonsLang = warnAlias "'commonsLang' has been renamed to 'commons-lang'" commons-lang; # Added 2026-02-08
   commonsLogging = warnAlias "'commonsLogging' has been renamed to 'commons-logging'" commons-logging; # Added 2026-02-08
   commonsMath = warnAlias "'commonsMath' has been renamed to 'commons-math'" commons-math; # Added 2026-02-08
+  compactc = compact; # Added 2026-05-12
   computecpp = throw "'computecpp' has been removed because its source has been pulled"; # Added 2025-12-20
   computecpp-unwrapped = throw "'computecpp-unwrapped' has been removed because its source has been pulled"; # Added 2025-12-20
   conduwuit = throw "'conduwuit' has been removed as the upstream repository has been deleted. Consider migrating to 'matrix-conduit', 'matrix-continuwuity' or 'matrix-tuwunel' instead."; # Added 2025-08-08
