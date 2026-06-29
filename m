From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 25.10.2 -> 26.04.4
Date: Mon, 29 Jun 2026 13:30:33 +0000
Message-ID: <535746.c4833148235@nixpkgs.nixlore.dev>
In-Reply-To: <535746@nixpkgs.nixlore.dev>
References: <535746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535746#issuecomment-4833148235
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a couple custom workflows at hand. These were for molecular dynamics using GROMACS installed in a Docker container. I ran these to verify 1) they ran without error, 2) gave same output as expected from being run on a non-NixOS system and 3) these actually used the GPUs.
