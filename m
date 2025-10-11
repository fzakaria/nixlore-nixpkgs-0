From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coverage-reporter: init at 0.6.17
Date: Sat, 11 Oct 2025 19:16:52 +0000
Message-ID: <442704.r3327538512@nixpkgs.nixlore.dev>
In-Reply-To: <442704@nixpkgs.nixlore.dev>
References: <442704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442704#pullrequestreview-3327538512
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Because you skip the tests, I would add a `versionCheckHook` to just check that the binary works (suggested in https://nixos.org/manual/nixpkgs/stable/#ssec-check-phase). See https://nixos.org/manual/nixpkgs/stable/#versioncheckhook
