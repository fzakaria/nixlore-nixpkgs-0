From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Mon, 25 May 2026 16:35:30 +0000
Message-ID: <522003.c4535744869@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4535744869
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CI failure is not a flake. I can consistently reproduce it.
> Please have a look at it @tomasriveral .

Yeah, it's an error that doesn't go away. I can't grasp what's wrong and everyone trying to help me neither can.

The only hint I have, is that the CI failure appeared when I added multi-licenses plugins and that vim-extradite is the first one (by commit and alphabetically [I think, though not sure]) to do so.
However, there are already plugins that have multiple licenses in overrides.nix
For example, see [augment-vim](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix#L260)

I will continue to investigate this issue later or tomorrow. Probably I will remove the vim-extradite commit to see if it's an issue with it or with multi-license plugins.

Thanks for your input.
