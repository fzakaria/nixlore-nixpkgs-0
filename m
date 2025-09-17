From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Wed, 17 Sep 2025 07:33:20 +0000
Message-ID: <443216.c3301680453@nixpkgs.nixlore.dev>
In-Reply-To: <443216@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#issuecomment-3301680453
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LordGrimmauld It might just be a preference thing but personally I prefer using `assert` for checking command outputs (which is also what the rest of the tests in this file do).

sure, but why not make both of them `assert` then, why test one with `grep` ?
