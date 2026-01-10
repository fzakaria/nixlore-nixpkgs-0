From: "LouisJalouzot" <LouisJalouzot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sat, 10 Jan 2026 09:56:00 +0000
Message-ID: <475273.c3732316182@nixpkgs.nixlore.dev>
In-Reply-To: <475273@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#issuecomment-3732316182
X-GitHub-Login: LouisJalouzot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @gaelj for taking a look at this PR! 

- I have moved the `meta` block at the end of the `package.nix` file
- I wrote a custom `update.sh` script referenced via `passthru.updateScript = ./update.sh` to update the `version` tag and the hashes. It skips if the version has not changed.
- I built and tested the application on my `x86_64-linux` machine.

I force pushed the changes to have a single init commit.
