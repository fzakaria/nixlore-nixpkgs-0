From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsi and dnst: NLNetLabs's command-line DNS utilities
Date: Tue, 26 May 2026 18:06:06 +0000
Message-ID: <521435.c4547210317@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435#issuecomment-4547210317
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp The dnsi project recommends installation with cargo, so I’m following that recommendation.
> dnst isn’t published on crates.io, so I’m using GitHub for that.

We still build with cargo, but we fetch the sources from github, which is the authoritative source in this case.
The releases are published on github, so I think it's better to stick with fetchFromGitHub here.
