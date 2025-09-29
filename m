From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: Default host does not match Immich default, leading to IPv6-only listening
Date: Mon, 29 Sep 2025 11:28:50 +0000
Message-ID: <446995.c3346434920@nixpkgs.nixlore.dev>
In-Reply-To: <446995@nixpkgs.nixlore.dev>
References: <446995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446995#issuecomment-3346434920
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's sensible to set this to `0.0.0.0` as you probably want to set up a reverse proxy in front of immich.
We could change the default to `127.0.0.1` but I fear it's too late for that now.
