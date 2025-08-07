From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-rules-cachyos: use upstream versions
Date: Thu, 07 Aug 2025 16:21:52 +0000
Message-ID: <431747.c3164909779@nixpkgs.nixlore.dev>
In-Reply-To: <431747@nixpkgs.nixlore.dev>
References: <431747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431747#issuecomment-3164909779
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest doing something like what I've done with `gpredict`/`gpredict-unstable`: split it out into two packages so that those that want latest stable can have latest stable and those that want the git version (or close to it) can use the unstable package. Honestly if both were available I'd probably choose the more up-to-date version, but I can also see why some people would probably prefer to have the tagged version (particularly e.g. in a server context).
