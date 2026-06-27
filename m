From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Sat, 27 Jun 2026 12:05:36 +0000
Message-ID: <535845.c4817342146@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845#issuecomment-4817342146
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deeply disappointed by the wall of LLM slop, that would have been a "we need to replace the zipped package with a nix-provided one", but patch does work. 

Since the original 1.22 rewrite was not tested on Darwin, I've gone ahead and tried to build it on my own machine. Seems to be working fine as well, minus macOS displaying "Electron" instead of Mailspring
