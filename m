From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix building with gcc.arch alderlake
Date: Sat, 06 Sep 2025 00:16:44 +0000
Message-ID: <440281.c3260109095@nixpkgs.nixlore.dev>
In-Reply-To: <440281@nixpkgs.nixlore.dev>
References: <440281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440281#issuecomment-3260109095
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry picked this pr onto my last locked commit, and it seems like that did not work - still looks like the same errors https://git.pleunetowne.com/mitchpleune/nixflakes/actions/runs/191/jobs/8

I'll check more thoroughly when I get home what is going on because I thought my build of the package directly with nix build instead of nixos-rebuild worked, but I must have gotten something confused
