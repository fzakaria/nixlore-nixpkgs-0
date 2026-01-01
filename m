From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: 0.11.4 -> 0.12.2
Date: Thu, 01 Jan 2026 10:46:31 +0000
Message-ID: <475094.c3703532998@nixpkgs.nixlore.dev>
In-Reply-To: <475094@nixpkgs.nixlore.dev>
References: <475094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475094#issuecomment-3703532998
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think it's an issue with the nixpkgs-review-gha environment, I started an upterm session in it and could reproduce the failure with `--rebuild` on master which is close enough to this passing hydra build's rev: https://hydra.nixos.org/build/317975629.~~ Nevermind.

The test error was due to `list_of_processes` returning `None`. After it's built (bottom 0.12.2), the program seems to work well, I can see the list of processes.
~~What sandbox level does hydra use for darwin builds?~~
