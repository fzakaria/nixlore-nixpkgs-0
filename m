From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/styleguide: fix meta-commentary example's styling
Date: Sun, 27 Sep 2026 08:57:47 +0000
Message-ID: <567383.patch.dae69f6c3232@nixpkgs.nixlore.dev>
In-Reply-To: <567383@nixpkgs.nixlore.dev>
References: <567383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567383/commits/dae69f6c3232d158169f2e4ee49b3bca5b150b60
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github's markdown renderer combines the two bad/good examples into one
line without a extra space leading to a incredible amount of confusion.

Co-Authored-By: ryndubei <vasily.sterekhov@protonmail.com>
Co-Authored-By: jappeace <jappieklooster@hotmail.com>
---
 doc/styleguide.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/styleguide.md b/doc/styleguide.md
index 6f3c63ca201a..8649548f52c2 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -90,11 +90,13 @@ Don't describe what the documentation does. Just do it.
 **Don't:**
 
 > This section explains how to configure networking.
+
 > The following guide walks you through setting up a web server.
 
 **Do:**
 
 > Configure networking by setting:
+
 > Set up a web server:
 
 ### Code Examples
