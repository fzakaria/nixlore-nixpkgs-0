From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: 1.14.2 -> 1.16.1
Date: Mon, 01 Dec 2025 09:16:20 +0000
Message-ID: <466399.c3595432388@nixpkgs.nixlore.dev>
In-Reply-To: <466399@nixpkgs.nixlore.dev>
References: <466399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466399#issuecomment-3595432388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @sarahec would you have some time to look into those darwin failures?
> > > 
> > > 
> > > @GaetanLepage it builds fine with `--option sandbox false` which is the Hydra default for Darwin. It adapts to having no network access by skipping those tests.
> > > With the sandbox enabled, 54 tests fail with `OSError: Unable to locate executables directory within: /nix/var/nix/builds...`
> > 
> > 
> > Ok, makes sense then. Would `__darwinAllowLocalNetworking` help to build it with the sandbox enabled?
> 
> I don't think so as it's not a network issue. You'll need somebody better versed in the sandbox to figure this out. (See https://github.com/search?q=repo%3Apypa%2Fhatch%20%22executables%20directory%22&type=code)

Ok thanks!
