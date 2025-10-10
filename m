From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 13:01:35 +0000
Message-ID: <450570.c3389962894@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3389962894
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still cant find a reference to cmake 3 being EOL. It'd be great to link to their announcement of it. 

Having a separate `cmake3` package wont change anything in nixpkgs wrt build failures or current work, they all point to `cmake`. No one is arguing that nixpkgs itself shouldn't choose and put it's effort to cmake 4 now if they like - but it's leaving a lot of users who use nix-shell/env/etc in the lurch and adding 40 lines of an overlay is not a trivial thing to do for everyone (me). As well as 3rd party apps and libraries I'm using. 

Having more work arounds for end users just makes it harder for people who want to use nixpkgs to get work done.
