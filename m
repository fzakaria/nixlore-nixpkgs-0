From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: add each phase to pre*Hook if they have been defined
Date: Mon, 27 Apr 2026 20:37:20 +0000
Message-ID: <514028.c4330284580@nixpkgs.nixlore.dev>
In-Reply-To: <514028@nixpkgs.nixlore.dev>
References: <514028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514028#issuecomment-4330284580
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > FYI, breaking changes are not allowed now according the [26.05](https://redirect.github.com/NixOS/nixpkgs/issues/503391) release schedule. Not sure if this is considered breaking though.
> > 
> > 
> > No this only adds functionality
> 
> This PR can change the build process. For example, package `foo` with `nativeBuildInputs = [ zig ]` not running these zig phases may start to run these zig hooks.

But that's contingent on whether `$dontUseZig*` is set or not.
