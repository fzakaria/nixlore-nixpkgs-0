From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dux Suite: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 16:52:01 +0000
Message-ID: <583093.c6636564191@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093#issuecomment-6636564191
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a tracker for darwin packages that have never built successfully on Hydra: [#563742](https://github.com/NixOS/nixpkgs/issues/563742)

These packages aren't listed there yet, but I think the suggested approaches are worth considering. Whether to restrict the supported platforms should probably be decided based on input from the maintainers and upstream. In the meantime, marking them as broken on Darwin seems like a reasonable temporary measure.
