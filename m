From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Fri, 15 May 2026 00:46:57 +0000
Message-ID: <517946.c4455874578@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4455874578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] python3.pkgs.pendulum on *-darwin
  - bisected on x86_64-darwin to fb7662cac95a19ace84befcd708cfc4742e35334 (maturin: 1.26. -> 1.13.1)
  - log e.g. https://hydra.nixos.org/build/328545627/nixlog/3/tail
  - revert in 4451449
