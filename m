From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Sun, 28 Jun 2026 17:20:22 +0000
Message-ID: <536357.c4826833664@nixpkgs.nixlore.dev>
In-Reply-To: <536357@nixpkgs.nixlore.dev>
References: <536357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536357#issuecomment-4826833664
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's a build failure, which can be reproduced by Hydra: https://hydra.nixos.org/build/333145002.
Don't know if the program requires more time to build than Hydra by default allows, or if there's some issue from some other package changing.

It also seems to not be in the cache on the nixos-26.05 branch, so that seems like it's an issue in stable too.
