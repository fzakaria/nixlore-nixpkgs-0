From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fmt_9: remove version
Date: Thu, 16 Apr 2026 10:38:45 +0000
Message-ID: <444918.c4259361482@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918#issuecomment-4259361482
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pascalj If you change the URL of jack-passthrough to point to my fork of jack-passthrough, I removed fmt as a dep.

AFAICT the only reason it was there to begin with was to print a single flag-style enum nicer in one place. Also, the package builds fine on my machine when I run `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p jack-passthrough`, so I'm not sure what was going wrong when you wrote your initial comment.

Here's the link to my fork: https://github.com/PowerUser64/jack-passthrough.

I can also patch this if you'd like. Just thought it made sense as part of this PR.
