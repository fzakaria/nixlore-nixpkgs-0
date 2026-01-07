From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: enable strictDeps
Date: Wed, 07 Jan 2026 21:01:07 +0000
Message-ID: <477782.c3720783758@nixpkgs.nixlore.dev>
In-Reply-To: <477782@nixpkgs.nixlore.dev>
References: <477782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477782#issuecomment-3720783758
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > neovim unwrapped fails on darwin, pls don't merge
> > 
> > 
> > Do you have the error available atm or is a review still running for darwin? I can try building it too otherwise.
> 
> I didn't run nixpkgs-review for darwin as soon as I realized that. Build log is https://gist.github.com/PerchunPak/56b5edb82cb4cd71be1b07e7a3a2ce08

I can recreate it myself, gonna see if i can figure it out unless someone is familiar with the dependency missing. 

I see that `libintl.dylib` is provided via `gettext` package
