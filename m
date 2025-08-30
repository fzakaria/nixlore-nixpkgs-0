From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copier: 9.9.0 -> 9.10.1
Date: Sat, 30 Aug 2025 05:22:22 +0000
Message-ID: <438512.c3238962271@nixpkgs.nixlore.dev>
In-Reply-To: <438512@nixpkgs.nixlore.dev>
References: <438512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438512#issuecomment-3238962271
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this is weird. The package builds and runs fine when I manually pull the PR branch, build, and execute it. However, `nixpkgs-review` somehow puts me into a broken state where the command doesn't work during its shell environment. I have confirmed they are the same copies of the binary that I am executing.

As far as I'm concerned, this can go forward and be merged. But something is wonky with `nixpkgs-review` surrounding this.
