From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-nettool: drop
Date: Tue, 11 Aug 2026 15:47:57 +0000
Message-ID: <551530.c5255462787@nixpkgs.nixlore.dev>
In-Reply-To: <551530@nixpkgs.nixlore.dev>
References: <551530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551530#issuecomment-5255462787
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We just had some discussion about this on Matrix
> 
> Oh, I didn't see that. Must be a room I'm not in. Care to share which?
> 

#dev:nixos.org

> > it might be good to use `lib.warnOnInstantiate` first, at least until the end of cycle, in case there are potential users relying on the tool (though I don't know about the risk for this specific package).
> 
> My impression was that package removals are to be expected on unstable, but I'm happy to join the discussion.
> 

There are different expectations floating around right now and since that's the case I figured it might be good if we are aggressive about this removal process while still giving plenty of warning. Marking things with warnOnInstantiate allows us to "softly" get rid of things and then when people complain we can see what to do without breaking anyone's setup.
