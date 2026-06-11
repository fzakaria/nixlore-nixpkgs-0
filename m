From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.2 -> 0.12.3
Date: Thu, 11 Jun 2026 16:05:43 +0000
Message-ID: <530655.c4682526373@nixpkgs.nixlore.dev>
In-Reply-To: <530655@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655#issuecomment-4682526373
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LOL I _just_ added an override. Should I remove it again and rebase on master? I did also encounter some fails in the following files though:
> 
> ```
> tests/plenary/api/api_spec.lua
> tests/plenary/babel/tangle_spec.lua
> tests/plenary/capture/datetree_spec.lua
> tests/plenary/init_spec.lua
> ```

Yes, let's see if it builds without the ui specs first. It built fine on my machine.
If we encounter other flaky tests, we can remove them in a follow-up.
