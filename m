From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: 2.3.7 -> 4.1
Date: Mon, 12 Jan 2026 11:14:10 +0000
Message-ID: <474418.c3738037315@nixpkgs.nixlore.dev>
In-Reply-To: <474418@nixpkgs.nixlore.dev>
References: <474418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474418#issuecomment-3738037315
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this MVAPICH branch with UCX backend on our OmniPath cluster and surprisingly it works out of the box, including SLURM integration. It is also faster than OpenMPI :sweat_smile: :heart:
