From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add system clipboard support
Date: Sat, 25 Jul 2026 17:43:00 +0000
Message-ID: <545553.c5079590805@nixpkgs.nixlore.dev>
In-Reply-To: <545553@nixpkgs.nixlore.dev>
References: <545553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545553#issuecomment-5079590805
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm against this, just add `xsel` or `wl-clipboard` or whatever you use to `environment.systemPackages`, `helix` will find and use it. Also In theory if you use a modern terminal supporting OSC52 it should work without any extra binary.
> 
> Personally the clipboard in `helix` always worked for me on every system and desktop I've ever used.

I'm using standard gnome-terminal on gnome shell and it is not working without something like xsel. 

We could use `programs.helix.enable` und put some clipboard manager into `environment.systemPackages`, what do you think?
