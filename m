From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Tue, 07 Jul 2026 13:23:43 +0000
Message-ID: <538641.c4904287281@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#issuecomment-4904287281
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.sdl3` does not fail on `master`, my testing on `staging-next` is blocked by systemd build failure.

Reading over the motivation again, i gather that this failure should not be triggered by a pkgsCross build but rather by binfmt emulation, which i at the moment am unable to test.

* Is this actually tested?
* Are you using AI to author this PR?
