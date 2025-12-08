From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: add tests
Date: Mon, 08 Dec 2025 14:12:21 +0000
Message-ID: <467255.c3627131063@nixpkgs.nixlore.dev>
In-Reply-To: <467255@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255#issuecomment-3627131063
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests fail (and timeout, looks like KVM passthru isn't working on the builder) on aarch64-linux: [#467255 (checks)](https://github.com/NixOS/nixpkgs/pull/467255/checks?check_run_id=57085829725)

A lot of nixos tests fail on aarch64-linux ofborg too. They should not fail on hydra though. I don't think it's worth marking as unsupported.
