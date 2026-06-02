From: "Ashik Salahudeen" <202316+aashiks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] revert typo in the description
Date: Tue, 02 Jun 2026 19:25:04 +0000
Message-ID: <527265.patch.cf876920a027@nixpkgs.nixlore.dev>
In-Reply-To: <527265@nixpkgs.nixlore.dev>
References: <527265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527265/commits/cf876920a0274507bdc6c7bf1f5965cf305d599b
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverted an unintentional typo
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ece6fa80d158..537ffbac59dd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25,7 +25,7 @@
    - `keys` is a list of your PGP/GPG key fingerprints.
 
    Specifying a GitHub account is required, because:
-   - you will get invited to the @NixOS/nixpkgs-maintainers teamq;
+   - you will get invited to the @NixOS/nixpkgs-maintainers team
    - once you are part of the @NixOS org, you can be requested for review;
    - once you can be requested for review, CI will request you review pull requests that modify a package for which you are a maintainer.
 
