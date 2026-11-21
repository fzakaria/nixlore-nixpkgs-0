From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildJavaPackage: init
Date: Sat, 21 Nov 2026 12:38:35 +0000
Message-ID: <571763.rc4652507817@nixpkgs.nixlore.dev>
In-Reply-To: <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev> <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763#discussion_r4652507817
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md

Adding the new h2 section changes the structure of the whole page/file.

- h1: Java (this page is about Java)
  - content about … ? First sentence says Ant-based Java packages.
  - h2: `buildJavaPackage`
    - content about `buildJavaPackage`

The existing content should also be nested under an h2, so that it's on the same level as the new section:

- h1: Java (this page is about Java)
  - h2: XYZ
    - content: Ant-based Java packages …
  - h2: `buildJavaPackage`
    - content: `buildJavaPackage`
