From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vscode-diff-nvim: move to non-generated
Date: Wed, 03 Dec 2025 18:20:25 +0000
Message-ID: <467493.c3608202062@nixpkgs.nixlore.dev>
In-Reply-To: <467493@nixpkgs.nixlore.dev>
References: <467493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467493#issuecomment-3608202062
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The plugin requires a C library, which needs to be compiled. We should move this to non-generated so hydra would build this plugin.
> > 
> > 
> > Did you see any others in overrides that could benefit from this?
> 
> There is definitely still a bunch of them left, but I moved just this plugin because I had #465208 in my inbox

Ah, yeah. I do see a bunch in there. Sounds like a good cleanup opportunity. Thanks for catching it
