From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: only expose unit tests in passthru
Date: Tue, 05 May 2026 12:02:46 +0000
Message-ID: <516804.c4378993462@nixpkgs.nixlore.dev>
In-Reply-To: <516804@nixpkgs.nixlore.dev>
References: <516804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516804#issuecomment-4378993462
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I fear it is time to just skip the unit tests on normal builds. I had hoped we can get to the bottom of the occasional check failures, but I'm somewhat out of ideas for now.

I think all this makes sense, except shouldn't we move this into `passthru.tests` so that at least ofborg and the automatic r-ryantm nix-update job will build it as well? Then it won't affect production builds on Hydra, but also won't be forgotten for version updates and pull requests.
