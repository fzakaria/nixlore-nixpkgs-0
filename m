From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Thu, 08 Jan 2026 20:07:56 +0000
Message-ID: <477302.c3725560384@nixpkgs.nixlore.dev>
In-Reply-To: <477302@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302#issuecomment-3725560384
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled `useBabelFish` on my system configuration back in 24.11 because it failed to build when `programs.git.prompt.enable` was set to true. I haven't turned it back on since then, but it wouldn't be ideal if similar modules that implement shell hooks broke because of this.
