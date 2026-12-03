From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ns-3: propagated pythonEnv prevents devShells custom Python envs from working properly
Date: Thu, 03 Dec 2026 09:41:12 +0000
Message-ID: <595801.c7374060533@nixpkgs.nixlore.dev>
In-Reply-To: <595801@nixpkgs.nixlore.dev>
References: <595801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595801#issuecomment-7374060533
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe pythonEnv can be removed fromn the propagatedBuildInputs since it is passed on via CMake. I haven't used ns-3 in years but I think it was done this way to expose the bindings via python.

> As a workaround we can swap the order of the packages in the shell.nix

This is the workaround I use for when this happens (and it does happen with several packages). 

If you find a better way feel free to submit a PR and ping me.
