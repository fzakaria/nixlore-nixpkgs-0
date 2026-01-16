From: "eval-exec" <eval-exec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Fri, 16 Jan 2026 08:58:01 +0000
Message-ID: <449108.c3758845352@nixpkgs.nixlore.dev>
In-Reply-To: <449108@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#issuecomment-3758845352
X-GitHub-Login: eval-exec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > How realistic is it that it will be used by other people?
> > 
> > 
> > This package is well know in WebKit users.
> 
> But do you have a concrete use case for it or are you adding just in case? For webkit we should be a bit stricter here, since it takes a lot of resources to build and often requires security patches.

Yes. the browser/launcher: https://github.com/igalia/cog, https://web-platform-tests.org/running-tests/wpewebkit_minibrowser.html, https://github.com/Igalia/meta-webkit, and the GNU/Emacs program.
