From: "AaronVerDow" <AaronVerDow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 19 Aug 2025 12:57:10 +0000
Message-ID: <434438.c3200653177@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-3200653177
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I had to add `documentation.man.generateCaches = true;` to my configuration.nix for this to work, but I don't think that's within the scope of an individual package.
> > > > Added this to my personal configs, looks good and works well.
> > > 
> > > 
> > > Interesting, I didn't have to enable that. What do you mean by not working?
> > 
> > 
> > I get the error:
> > ```
> > 'apropos .' failed; did you run mandb/makewhatis?
> > ```
> 
> Is `documentation.man.generateCaches = true;` slow for you? It takes forever on my machine, maybe something is blocking.

Not that I had noticed. I'm not sure how qman works without that option, on NixOS at least. Nixpkgs on another OS will probably be fine.
