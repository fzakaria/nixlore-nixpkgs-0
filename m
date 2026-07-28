From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: Make libraries for jcef plugin available
Date: Tue, 28 Jul 2026 15:16:20 +0000
Message-ID: <546636.c5106020550@nixpkgs.nixlore.dev>
In-Reply-To: <546636@nixpkgs.nixlore.dev>
References: <546636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546636#issuecomment-5106020550
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the IDEs are now built without the JCEF JDK, we should switch then:
https://github.com/JetBrains/intellij-community/commit/e79a28c88a0a6f7c8cc34496d4bc1aa0373270a7#diff-3506b19b394fa4f7dc92c9bcaef7e1567f7c3f4d0016d1e0256eeda68fd01b9eR372

Cool that they made this change in a minor release under a non-public ticket, it's not even mentioned in the public release notes.
