From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish on darwin
Date: Fri, 14 Nov 2025 01:52:22 +0000
Message-ID: <461406.c3530476559@nixpkgs.nixlore.dev>
In-Reply-To: <461406@nixpkgs.nixlore.dev>
References: <461406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461406#issuecomment-3530476559
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra does build fish on Darwin, not sure why you say it doesn’t. It hasn’t tried on this version yet. https://hydra.nixos.org/job/nixpkgs/trunk/fish.aarch64-darwin

That said there may have been some regressions from the latest staging next merge. I won’t be able to look at this until next week in case someone else has time.
