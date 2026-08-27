From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Thu, 27 Aug 2026 20:56:41 +0000
Message-ID: <555729.c5445125392@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5445125392
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are previous lock file version deprecated and the hash changes inevitable?

Upstream bumped the lock file version in 4.14.0: https://github.com/yarnpkg/berry/pull/7089

We briefly merged Yarn 4.14.0 which broke every package that depends on Yarn 4: https://github.com/NixOS/nixpkgs/pull/512685#issuecomment-4319558204

In https://github.com/NixOS/nixpkgs/pull/513745 we updated to Yarn 4.14.1 and patched every dependant to address the build failures.

Upstream bumped the lock file version in Yarn 4.15.0 again: https://github.com/yarnpkg/berry/pull/7135/changes#diff-51e4f558fae534656963876761c95b83b6ef5da5103c4adef6768219ed76c2deR5

Which caused the same mismatched version issues: https://github.com/NixOS/nixpkgs/pull/524710#issuecomment-4553701530
