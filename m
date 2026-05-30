From: "jmchapman" <jmchapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure zulip
Date: Sat, 30 May 2026 03:02:28 +0000
Message-ID: <525631.c4581429343@nixpkgs.nixlore.dev>
In-Reply-To: <525631@nixpkgs.nixlore.dev>
References: <525631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525631#issuecomment-4581429343
X-GitHub-Login: jmchapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes the build to fail and I couldn't rebuild my config without isolating it to zulip and disabling it. The workaround is to install an insecure version of electron which I for one don't want to do. 

Also, the error message doesn't tell you which package causes this so I didn't have a better way to debug it than turning on/off a bunch of packages I assume use electron until I narrowed it down to zulip.
