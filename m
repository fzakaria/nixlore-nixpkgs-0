From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libxlsxwriter: clean up and improve package
Date: Wed, 21 Jan 2026 14:24:35 +0000
Message-ID: <457259.c3778404890@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259#issuecomment-3778404890
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `testers.testMetaPkgConfig` however checks that the version in the `pkg-config` module matches the package version.
> 
> It actually doesn't afaik. You'd have to use `hasPkgConfigModules` and set `versionCheck = true`.

Ah, I now see that `versionCheck` defaults to `false`. While the test output suggests that the version is checked, it would actually pass despite a mismatch.
