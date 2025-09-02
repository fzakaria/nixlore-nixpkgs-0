From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell/hydra-report: speed up with --no-instantiate
Date: Tue, 02 Sep 2025 11:41:07 +0000
Message-ID: <439495.c3244964879@nixpkgs.nixlore.dev>
In-Reply-To: <439495@nixpkgs.nixlore.dev>
References: <439495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439495#issuecomment-3244964879
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome.

But something different: Nix-Eval-Jobs has a "--workers" parameter, which I had to enable to actually get multithreading. Am I missing something or can we have an easy win there?
