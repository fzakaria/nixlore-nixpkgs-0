From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: fix build by disabling a test
Date: Wed, 16 Jul 2025 22:20:16 +0000
Message-ID: <425900.c3081419341@nixpkgs.nixlore.dev>
In-Reply-To: <425900@nixpkgs.nixlore.dev>
References: <425900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425900#issuecomment-3081419341
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The numpy version we have is not compatible with 3.10, so it is fine to disable because we won't reintroduce a compatible version any more.

Numpy is a dependency of scipy, so it blocks the build of python310Packages.scipy, which is why it is related.
