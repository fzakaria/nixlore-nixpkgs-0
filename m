From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: Remove JDK from rpath reference and fix homePath for jdk-no-jcef
Date: Sun, 02 Aug 2026 07:25:44 +0000
Message-ID: <548171.c5156196451@nixpkgs.nixlore.dev>
In-Reply-To: <548171@nixpkgs.nixlore.dev>
References: <548171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548171#issuecomment-5156196451
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since idea bundles jcef itself I'm not sure jetbrains.jdk is needed anymore.

I changed it to `jdk-no-jcef` over there, but I never looked too much into how the IDEs rely on the custom JDK aside from having had JCEF bundled. What else does it provide?
We at the very least still need it to build the source IDEs.
