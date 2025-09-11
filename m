From: "wrrrzr" <wrrrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readline: init
Date: Thu, 11 Sep 2025 14:00:07 +0000
Message-ID: <441801.c3280903264@nixpkgs.nixlore.dev>
In-Reply-To: <441801@nixpkgs.nixlore.dev>
References: <441801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441801#issuecomment-3280903264
X-GitHub-Login: wrrrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What module?
> 
> This module. What I meant was instead of having these settings added to the `finalConfig`, you'd instead write them as part of `programs.readline.variables` and `programs.readline.bindings`.

I think it very hard to implement and useless.
Rhel option have comment, if statement, etc.
I don't see any downsides to create standalone option for default rhel config.
