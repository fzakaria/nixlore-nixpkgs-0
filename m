From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 16 Jun 2026 18:50:40 +0000
Message-ID: <530138.r4509142717@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#pullrequestreview-4509142717
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

Unfortunately running `nixpkgs-review` runs into the following error for me:
```
error: hash mismatch in fixed-output derivation '/nix/store/igslsa6nvsw52v786f0x1sjmlwjxkm47-proton-drive-cli-node_modules-0.4.2.drv':
         specified: sha256-8F1wphESKqr9s00BPH6gClkxsOuuMQBpRsL8yx+FHms=
            got:    sha256-nL+HjHH+L+C8r3vxQGZyis/X1MDwdJYn535HxCnliVM=
```
So I cannot build the package?!
Ran it multiple times and the output hash does not seem stable for me for some reason :/

Otherwise the diff looks fine to me. I did leave some more general comments and questions.

Lastly, when fixing issues, you can just squash and force push your commits. Such that you end up with one commit adding you as maintainer and a second commit to init this package.
