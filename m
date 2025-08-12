From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ci/default: adjustments for removal of Nix 2.3
Date: Tue, 12 Aug 2025 12:00:52 +0000
Message-ID: <433053.c3179025512@nixpkgs.nixlore.dev>
In-Reply-To: <433053@nixpkgs.nixlore.dev>
References: <433053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433053#issuecomment-3179025512
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprise:

> The job has exceeded the maximum execution time of 3m0s

Not sure why this wasn't visible on this PR, at least initially (it is now). Maybe I just overlooked it. So the fix is simple - allow this job to run longer!
