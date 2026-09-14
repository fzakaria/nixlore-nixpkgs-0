From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Mon, 14 Sep 2026 06:15:02 +0000
Message-ID: <530138.c5659805647@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-5659805647
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently there is still the same issue as I described [here](https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-4745289292)... `nix-build -A proton-drive-cli` works for me locally and also consistently gives the same hash as is committed in the pr. So I'm confused why `nixpkgs-review` is 'seeing' a different hash.

Sorry for the long delay, but I believe this is fixed in my latest push! 

I rebased on to master to check, and it seemed that my change to maintainers.nix had a conflict against master. `nixpkgs-review` is passing for me again now.
