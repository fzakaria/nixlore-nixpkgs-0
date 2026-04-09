From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrappable gradle
Date: Thu, 09 Apr 2026 10:08:52 +0000
Message-ID: <508274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508274
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216

gradle needs gradle to build.

The last version that doesn't need gradle is https://github.com/gradle/gradle/tree/e09125febb2abd4d5eb70714ff68cdc76ee7dc45 according to https://discuss.gradle.org/t/building-gradle-from-pure-source-without-any-bootstrap-binaries/19398/6

Also gradle needs many java/kotlin libraries. 

The first step might be use gradle mitm in nixpkgs to build gradle with prebuilt dependencies, but all gradle versions are built from source code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508274
