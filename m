From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirty-equals: fix tests, modernize
Date: Wed, 26 Aug 2026 22:04:52 +0000
Message-ID: <545428.c5431655058@nixpkgs.nixlore.dev>
In-Reply-To: <545428@nixpkgs.nixlore.dev>
References: <545428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545428#issuecomment-5431655058
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do see a failure in the dependencies for `python315Packages.passthru.tests.pytest` now that the test is actually running. I don't think that needs to be fixed here, but it might be nice given the commit message that says it's fixing tests.

Thanks, I'll take a look when my build machine is free. If it's only a failure for a dependency and only for `python315Packages` I'll probably consider it outside the scope of this PR though (Python 3.15 is only a release candidate as far as I can see).
