From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: marked supported on Darwin but dependency isn't
Date: Sun, 26 Apr 2026 18:37:29 +0000
Message-ID: <513758.c4322718178@nixpkgs.nixlore.dev>
In-Reply-To: <513758@nixpkgs.nixlore.dev>
References: <513758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513758#issuecomment-4322718178
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it is packaged right now hinges on `electron` being available: https://github.com/NixOS/nixpkgs/blob/a3854adcaf99548d2a7b3bb72710a0b7d100c63f/pkgs/by-name/gi/github-desktop/package.nix#L172

I'll look in a way to package for darwin, but I might need some help with testing from you as I can't really test it (and I have little to no knowledge about packaging for nix-darwin)
