From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 1 - 2025-12-06
Date: Wed, 10 Dec 2025 12:48:13 +0000
Message-ID: <468267.c3636942915@nixpkgs.nixlore.dev>
In-Reply-To: <468267@nixpkgs.nixlore.dev>
References: <468267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468267#issuecomment-3636942915
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `libsndfile` broke, on aarch64-darwin only
  report says this blocks > 7k jobs on Hydra
  https://hydra.nixos.org/build/315983923#tabs-buildsteps
  A weird regression.  Retried a few times and I can reproduce it, too.
  
  See e0d2da7967a3 for workaround and more explanation.
