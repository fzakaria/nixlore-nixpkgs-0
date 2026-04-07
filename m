From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packcc: 3.0.0 -> 3.1.0
Date: Tue, 07 Apr 2026 01:46:21 +0000
Message-ID: <501604.c4195968503@nixpkgs.nixlore.dev>
In-Reply-To: <501604@nixpkgs.nixlore.dev>
References: <501604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501604#issuecomment-4195968503
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi It seems like this bump may have broken tests on darwin?
- https://hydra.nixos.org/job/nixpkgs/unstable/packcc.aarch64-darwin
- https://hydra.nixos.org/build/324030665/nixlog/1

Noticing because I have `packcc` in the passthru tests for `bats`. I'm temporarily removing it since I need to PR a fix for bats, but I'd like to revert when this is sorted if you can give me a ping.
