From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 12:33:43 +0000
Message-ID: <434081.c3193642559@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3193642559
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does `nix-update-script` work for `fetchgit`? Can't remember, but if so, you should prob add:
> > ```nix
> >   passthru.updateScript = nix-update-script { };
> > ```
> 
> I honestly don't know 😢

Or switch to `fetchFromGithub`, lol. 😆
