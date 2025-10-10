From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 13:47:32 +0000
Message-ID: <450570.c3390243222@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3390243222
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What stops you from adding the same compatibility policy to your projects instead? These are really simple changes.

Sure, they might be, but I already have many "simple" work arounds in my nix-shells that add up. I also don't control all 3rd party builds I use. I _can_ work around this. But, again, since cmake3 seems to be an active, maintained version, I don't understand why. 

Imperfect counter example: nixpkgs has jdk8-jdk24 - It's "simple" to update to jdk24 - jdk24 will run jdk8 bytecode and compile it, etc, etc. but jdk8 is maintained (probably forever :D).

You can make your consumers work around any issue, but in this instance I'm just not seeing why.
