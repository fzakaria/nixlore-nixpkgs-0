From: "FoxxMD" <FoxxMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Wed, 03 Jun 2026 14:03:08 +0000
Message-ID: <519119.c4613172134@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#issuecomment-4613172134
X-GitHub-Login: FoxxMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of making MS conform to the XDG spec. Along with nix it also solves another issue I've had which is some users want to store config separately than persistent data ( FoxxMD/multi-scrobbler#573 )

This will require a bit of testing to make sure i don't break current behavior and some refactoring of the docker image. It also means, probably, a breaking change for anyone running [local installs](https://docs.multi-scrobbler.app/installation/#local-installation). I'm going to open a new issue for this.
