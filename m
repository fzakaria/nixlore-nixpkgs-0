From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 26.05.1.1 -> 26-05-2-1
Date: Wed, 15 Jul 2026 16:16:08 +0000
Message-ID: <541932.c4982814936@nixpkgs.nixlore.dev>
In-Reply-To: <541932@nixpkgs.nixlore.dev>
References: <541932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541932#issuecomment-4982814936
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llakala the pyslurm build failures are expected and are no blocker (pyslurm is typically behind the latest stable).
I am going to merge this since it fixes a critical bug that leads to a total crash with the current version.
