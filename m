From: "Matteo Martelli" <matteomartelli3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add note about LUKS in installation chapter
Date: Sun, 06 Sep 2026 13:10:06 +0000
Message-ID: <560542.patch.8f89c5f5c8a8@nixpkgs.nixlore.dev>
In-Reply-To: <560542@nixpkgs.nixlore.dev>
References: <560542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560542/commits/8f89c5f5c8a8f423471620be7f6242a990c917c8
X-GitHub-Login: mattmart3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.chapter.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 402c285d4456..a5445f8b62c6 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -285,6 +285,11 @@ Once complete, you can follow with
 #### Formatting {#sec-installation-manual-partitioning-formatting}
 []{#sec-installation-partitioning-formatting} <!-- legacy anchor -->
 
+::: {.note}
+If you want to setup an encrypted file system for your main *root* partition,
+see [](#sec-luks-file-systems) before formatting it.
+:::
+
 Use the following commands:
 
 -   For initialising Ext4 partitions: `mkfs.ext4`. It is recommended
