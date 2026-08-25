From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: list nix fmt first among formatter commands
Date: Tue, 25 Aug 2026 14:30:28 +0000
Message-ID: <556421.patch.a4ee65cba14b@nixpkgs.nixlore.dev>
In-Reply-To: <556421@nixpkgs.nixlore.dev>
References: <556421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556421/commits/a4ee65cba14b28afa8bc355936282cec1b6d706e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put the simplest command first so new contributors are less
likely to reach for nix-shell or nix develop by default.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 CONTRIBUTING.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 6e56cc1a792c..3967caa1bf4b 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -587,9 +587,9 @@ CI [enforces](./.github/workflows/lint.yml) all Nix files to be formatted using
 
 You can ensure this locally using either of these commands:
 ```
-nix-shell --run treefmt
-nix develop --command treefmt
 nix fmt
+nix develop --command treefmt
+nix-shell --run treefmt
 ```
 
 If you're starting your editor in `nix-shell` or `nix develop`, you can also set it up to automatically run `treefmt` on save.
