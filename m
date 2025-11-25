From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: label musl itself
Date: Tue, 25 Nov 2025 12:30:30 +0000
Message-ID: <464915.patch.8151260a2bc5@nixpkgs.nixlore.dev>
In-Reply-To: <464915@nixpkgs.nixlore.dev>
References: <464915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464915/commits/8151260a2bc58b9c8645c07e35c908d1b1a3e0fa
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 0ce739384228..542e327e5026 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -332,6 +332,7 @@
       - changed-files:
           - any-glob-to-any-file:
               - pkgs/os-specific/linux/musl/**/*
+              - pkgs/by-name/mu/musl/**/*
 
 "6.topic: nim":
   - any:
