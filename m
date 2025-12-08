From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: add tests
Date: Mon, 08 Dec 2025 14:10:16 +0000
Message-ID: <467255.r3552271011@nixpkgs.nixlore.dev>
In-Reply-To: <467255@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255#pullrequestreview-3552271011
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tests fail (and timeout, looks like KVM passthru isn't working on the builder) on aarch64-linux: https://github.com/NixOS/nixpkgs/pull/467255/checks?check_run_id=57085829725

But it seems fine to ignore that for now. Having the tests at least run on x86_64-linux is good enough for a start. We should mark it as broken on aarch64-linux though.
