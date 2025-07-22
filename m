From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] python313Packages.textfsm: 1.1.3 -> 2.1.0
Date: Tue, 22 Jul 2025 09:02:56 +0000
Message-ID: <427379.c3101765012@nixpkgs.nixlore.dev>
In-Reply-To: <427379@nixpkgs.nixlore.dev>
References: <427379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427379#issuecomment-3101765012
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.pytest-ansible` seems to build on release-25.05 in hydra, but not for me on the community builder. Thus, I think this is a sandbox related issue.

`python3Packges.napalm` should be fixed with the commit I just added, will test again.
