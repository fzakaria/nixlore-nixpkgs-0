From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchtorrent: don't run these tests on Hydra
Date: Sun, 30 Nov 2025 21:56:34 +0000
Message-ID: <464999.c3593574707@nixpkgs.nixlore.dev>
In-Reply-To: <464999@nixpkgs.nixlore.dev>
References: <464999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464999#issuecomment-3593574707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, looks wrong.  This didn't remove the jobs.  The `hydraPlatforms` is on a wrong thing, I assume.
