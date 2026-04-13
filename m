From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Mon, 13 Apr 2026 13:11:40 +0000
Message-ID: <464575.c4236626066@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4236626066
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, you're welcome to try. It works, I just thought you wouldn't be keen to adopt a patch the upstream had rejected.

This does work, but only if we set DOTNET_HOST_PATH or DOTNET_ROOT.  I wonder if we should do that in bin/dotnet using a wrapper instead of a symlink.

@JamieMagee does that sound reasonable?  If so, do you think we should prefer one var or the other?  My instinct is to use DOTNET_HOST_PATH, since it's more specific.
