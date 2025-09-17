From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Wed, 17 Sep 2025 10:03:09 +0000
Message-ID: <443216.r3233662008@nixpkgs.nixlore.dev>
In-Reply-To: <443216@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#pullrequestreview-3233662008
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, the "happy path" works, but if the version is broken the test will stall.
