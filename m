From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libxlsxwriter: clean up and improve package
Date: Wed, 14 Jan 2026 19:48:03 +0000
Message-ID: <457259.c3751344087@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259#issuecomment-3751344087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `testers.testMetaPkgConfig` however checks that the version in the `pkg-config` module matches the package version.

It actually doesn't afaik. You'd have to use `hasPkgConfigModules` and set `versionCheck = true`.
