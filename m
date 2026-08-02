From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: Remove JDK from rpath reference and fix homePath for jdk-no-jcef
Date: Sun, 02 Aug 2026 13:24:59 +0000
Message-ID: <548171.r4838593915@nixpkgs.nixlore.dev>
In-Reply-To: <548171@nixpkgs.nixlore.dev>
References: <548171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548171#pullrequestreview-4838593915
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm the IDEs are still working and `nix why-depends --precise -f . jetbrains.jdk openjdk25` returns `'jetbrains.jdk' does not depend on 'openjdk25'`.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
