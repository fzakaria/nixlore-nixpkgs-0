From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Evaluation warnings when evaluating `nix.tests.simpleUefiSystemdBoot`
Date: Thu, 30 Apr 2026 23:29:19 +0000
Message-ID: <514435.c4356855876@nixpkgs.nixlore.dev>
In-Reply-To: <514435@nixpkgs.nixlore.dev>
References: <514435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514435#issuecomment-4356855876
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix.tests` are integration tests that are run to check if the nix binary is doing everything right. In the package definition for `nix` we can see that the source of this check is from `nixosTests.installer.simpleUefiSystemdBoot`. It is located in nixos/tests, under installer tests.
