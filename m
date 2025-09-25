From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.2.2 -> 0.2.3
Date: Thu, 25 Sep 2025 08:25:14 +0000
Message-ID: <445023.c3332802803@nixpkgs.nixlore.dev>
In-Reply-To: <445023@nixpkgs.nixlore.dev>
References: <445023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445023#issuecomment-3332802803
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I waited for the hashes calculated in the CI to settle.
But looks like Darwin aarch does not build anyway because bazel is not building ( https://logs.ofborg.org/?key=nixos/nixpkgs.445023&attempt_id=69e62c67-af61-4fb8-aec5-da2cb5124b27 ). So taking that out of the supported systems out for now (I think @emilazy was investigating building bazel 7 on aarch64-darwin).

Anyway, ready to review now.
