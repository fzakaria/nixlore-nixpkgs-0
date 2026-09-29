From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] beamPackages.mixRelease: refactor phases into hooks
Date: Tue, 29 Sep 2026 15:23:05 +0000
Message-ID: <563431.c5893244018@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431#issuecomment-5893244018
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Seems we lost the executable bit on a bug that actually existed before this PR. I'll get a fix prepared.

FYI, I couldn't even get past building akkoma-admin-fe in trying to reproduce. https://hydra.nixos.org/build/347304269
