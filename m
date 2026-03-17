From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Tue, 17 Mar 2026 02:13:47 +0000
Message-ID: <490000.c4071865559@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-4071865559
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another use case that currently does not work on NixOS, but would work after doing what this issue proposes, is ability to build a compiler from source, and have it work without patches.

No, it would work after doing what this issue proposes, plus adding headers to standard header locations, and adding libc to the standard locations as well...

At this point you're getting close to saying NixOS should have a FHS `/usr`, and I am pretty certain the decision about that has been set long ago.
