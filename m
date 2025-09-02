From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Requiring confirmation to leave fresh terminal
Date: Tue, 02 Sep 2025 13:14:34 +0000
Message-ID: <439385.c3245297867@nixpkgs.nixlore.dev>
In-Reply-To: <439385@nixpkgs.nixlore.dev>
References: <439385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439385#issuecomment-3245297867
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I have used kitty with shellIntegration with fish, bash and nushell and none of them cause the problem, are you sure you don't have any job running in the background as part of your prompt or something?
> > 
> > 
> > I assume theyre not using shellIntegration _at all_.
> 
> why would the apt install work then? presumably it has the same config

I can't remember why ngl, I think its because it can source an expected binary in /usr/bin or smtn??? I dont remember exactly but nix's sandbox does smtn i think.
