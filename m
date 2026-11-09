From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 21:29:23 +0000
Message-ID: <585169.c6751947379@nixpkgs.nixlore.dev>
In-Reply-To: <585169@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#issuecomment-6751947379
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build (both binary and tests) on aarch64 via binfmt-qemu.  I deployed to my server and everything seems to be running fine.

> Obviously others' builds have succeeded. Is this flaky or something?

I've never seen the tests fail.  In my experience, if they build, they pass.  Getting them to build and not time-out is the challenge.
