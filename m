From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.withPackages: add withDocs, withSources and expose texliveFullWithDocs at top level
Date: Tue, 10 Mar 2026 08:49:43 +0000
Message-ID: <497867.r3920754974@nixpkgs.nixlore.dev>
In-Reply-To: <497867@nixpkgs.nixlore.dev>
References: <497867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497867#pullrequestreview-3920754974
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests (`nix-build ../../../../.. -A tests.texlive --no-out-link`) and build of `texliveFullWithDocs` (`nix build .#texliveFullWithDocs`) pass (on `x86_64-linux`), so looks good to me.

Reviewed-by: chrjabs <chrjabs@users.noreply.github.com>
