From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Thu, 14 May 2026 18:22:43 +0000
Message-ID: <520162.c4453520727@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-4453520727
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it doesn't just depend upon the input emulation portal but also xwayland support.

I'm using niri, which doesn't have built-in xwayland and instead relies upon [xwayland-satellite](https://github.com/Supreeeme/xwayland-satellite). It seems like satellite doesn't handle XTEST yet. I'm going to submit a feature request now, but in the meantime I think it's still fair to provide this as an option for users whose compositors don't have this particular xwayland integration.
