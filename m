From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Evaluation warnings when evaluating `nix.tests.simpleUefiSystemdBoot`
Date: Wed, 29 Apr 2026 09:23:01 +0000
Message-ID: <514435.c4342379992@nixpkgs.nixlore.dev>
In-Reply-To: <514435@nixpkgs.nixlore.dev>
References: <514435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514435#issuecomment-4342379992
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably mean `nixosTests.installer.simpleUefiSystemdBoot` right?
The initrd warning is somewhat expected since we have `nixosTests.installer-systemd-stage-1.simpleUefiSystemdBoot` to test this with systemd-stage-1 and the previous for tests without.
