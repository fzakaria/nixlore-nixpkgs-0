From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 10:47:57 +0000
Message-ID: <585169.r5824786282@nixpkgs.nixlore.dev>
In-Reply-To: <585169@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#pullrequestreview-5824786282
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good.

I built this locally on x86_64 and ran the nixos tests.

I am unable to build this on aarch64 because the tests are failing to build yet again.  I don't think `rustc was terminated by a deadly signal` has anything to do with this PR.  I'm going to hope that hydra's bigger machines have more success than my tiny VM.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
