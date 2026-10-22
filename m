From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Dux Labs suite: rename from Dank Linux, update packages to 2.0.0, rename packages
Date: Thu, 22 Oct 2026 08:53:29 +0000
Message-ID: <576876.c6336774201@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876#issuecomment-6336774201
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a build and manual test Dux Calendar yesterday from this PR, everything is working as expected. Have a question on a decision to use `buildGo127Module` over `buildGoLatestModule` . I understand that upstreams now requires go 1.27 and `buildGoModule` is still on 1.26, but according to [Go toolchain/builder upgrade policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy) doesn't it more preferable to use `buildGoLatestModule` until the build is broken then we pin the version?
