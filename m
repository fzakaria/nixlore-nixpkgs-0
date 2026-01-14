From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libxlsxwriter: clean up and improve package
Date: Wed, 14 Jan 2026 17:29:48 +0000
Message-ID: <457259.c3750717635@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259#issuecomment-3750717635
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I overlooked this PR. Please rebase. Also, it would be nice to add `versionCheckHook`.

The derivation does not produce any binaries we could test with `versionCheckHook` as far as I can tell.

`testers.testMetaPkgConfig` however checks that the version in the `pkg-config` module matches the package version.
