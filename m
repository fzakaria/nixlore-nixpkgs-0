From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot: 3rd party libraries patches
Date: Wed, 01 Apr 2026 16:57:25 +0000
Message-ID: <505677.c4171540244@nixpkgs.nixlore.dev>
In-Reply-To: <505677@nixpkgs.nixlore.dev>
References: <505677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505677#issuecomment-4171540244
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be nice if we could somehow know which dependencies are safe to replace.  Harfbuzz for example is listed as unmodified, but what if that changes?  ICU supposedly has some custom config, but should that really supersede whatever changes the nixpkgs one has?

Also, a lot of these patches look like they have been merged upstream.  Perhaps some of them are in the nixpkgs versions.  I'm not sure how actively they update the godot dependencies.

If there's anything that's definitely causing problems, we can switch to builtin.
