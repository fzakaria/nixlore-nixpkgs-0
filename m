From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:51:11 +0000
Message-ID: <504078.c4151159198@nixpkgs.nixlore.dev>
In-Reply-To: <504078@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#issuecomment-4151159198
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > endpoint and token must be valid strings
> 
> I think its `require`ing the module then throwing on function calls inside of it.

`require`ing the `health` module shouldn't be invoking any function calls: https://github.com/sourcegraph/sg.nvim/blob/master/lua/sg/health.lua
