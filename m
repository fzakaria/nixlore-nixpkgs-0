From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: fix build by disabling a test
Date: Thu, 17 Jul 2025 06:14:47 +0000
Message-ID: <425900.c3082718401@nixpkgs.nixlore.dev>
In-Reply-To: <425900@nixpkgs.nixlore.dev>
References: <425900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425900#issuecomment-3082718401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Numpy is a dependency of scipy, so it blocks the build of python310Packages.scipy, which is why it is related.

OK I understand, but this PR is about `python311Packages.scipy`, not `python310Packages.scipy`.
