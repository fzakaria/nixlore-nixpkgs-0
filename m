From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Thu, 21 May 2026 16:13:26 +0000
Message-ID: <522003.c4510229403@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4510229403
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ShadowRZ , I overrode those licenses. I have a few questions:
1. Do you want to be co-authored for the commits you helped me?
2. Do you think I should add a small comment explain the non trivial licenses. (ex: clang_complete)?
3. Do you understand why ? PR / Build /x86_64-linux: shell, docs,, lib, tarball fails?
It does so while examinating vim-extradite. `error: stack overflow; max-call-depth exceeded` It was the first one I set with multiple licenses. 
There are already examples in nixpkgs where multiple licenses in a vimPlugin didn't cause problem
https://github.com/NixOS/nixpkgs/blob/b1565ec8fd8b64e14d301065fce7ede832d64969/pkgs/applications/editors/vim/plugins/overrides.nix#L5198-L5206
