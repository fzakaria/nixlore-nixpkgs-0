From: "afeuerstein" <afeuerstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf-unwrapped-147.0-1
Date: Fri, 05 Jun 2026 22:11:40 +0000
Message-ID: <482250.c4635975973@nixpkgs.nixlore.dev>
In-Reply-To: <482250@nixpkgs.nixlore.dev>
References: <482250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482250#issuecomment-4635975973
X-GitHub-Login: afeuerstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The stable darwin branch is still broken, is there something missing to backport there?
> 
> https://hydra.nixos.org/build/320743126
> 
> https://github.com/NixOS/nixpkgs/commits/nixpkgs-25.11-darwin/pkgs/applications/networking/browsers/librewolf

Disabling LTO on non-linux machines lets me build librewolf again on darwin. I have opened a PR: https://github.com/NixOS/nixpkgs/pull/528604
