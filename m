From: "Badjowk" <Badjowk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Sun, 24 May 2026 18:07:38 +0000
Message-ID: <523427.c4529565571@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4529565571
X-GitHub-Login: Badjowk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I spent like 45 mins pouring over this issue with claude and asked it to summarize what was learned. hope it helps.
> > 
> > 
> > I know you're trying to be helpful which I appreciate but pasting all that stuff here is just making the thread harder to read. Save your tokens.
> > Setting gamescopeSession=false does indeed work for me in the meantime, though Steam only seems to launch for me when run from a terminal.
> > Another very dirty temporary workaround, you can remove the setuid bit from bwrap manually: sudo chmod u-s [path to bwrap here] as I needed to for joining up with some friends last minute.
> 
> Sorry. Deleted.

worked for me as well. launches fine for me from my application launcher as well. not sure what I did different.
