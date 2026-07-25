From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add system clipboard support
Date: Sat, 25 Jul 2026 11:45:46 +0000
Message-ID: <545553.r4779202222@nixpkgs.nixlore.dev>
In-Reply-To: <545553@nixpkgs.nixlore.dev>
References: <545553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545553#pullrequestreview-4779202222
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against this, just add `xsel` or `wl-clipboard` or whatever you use to `environment.systemPackages`, `helix` will find and use it. 
Also In theory if you use a modern terminal supporting OSC52 it should work without any extra binary.

Personally the clipboard in `helix` always worked for me on every system and desktop I've ever used.
