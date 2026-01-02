From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: fix build with gcc 15
Date: Fri, 02 Jan 2026 00:00:07 +0000
Message-ID: <476073.c3704247633@nixpkgs.nixlore.dev>
In-Reply-To: <476073@nixpkgs.nixlore.dev>
References: <476073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476073#issuecomment-3704247633
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this locally with this fix, and a minimal `nixosTests.vector.api`

Since this fixes build, merging https://hydra.nixos.org/build/318220211
