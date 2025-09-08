From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: add hiprt support
Date: Mon, 08 Sep 2025 12:32:38 +0000
Message-ID: <441142.c3266082316@nixpkgs.nixlore.dev>
In-Reply-To: <441142@nixpkgs.nixlore.dev>
References: <441142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441142#issuecomment-3266082316
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The hiprt option can be enabled now. But it crashes blender when I enable it and switch to the render view with cycles+gpu. I have an RX6800xt. From what I found the 6000 series should be supported. So I don't know what's causing it to crash yet.
> > Is it possible to have more verbose logging on blender?
> 
> I'm not sure if this is exactly what you're looking for, but you can find logs in case of a crash here. On a crash, a file named blender.crash.txt is written in /tmp directory.

I'll check it out and post them here.
I'm also getting some debug logs from: `./result/bin/blender --factory-startup --debug-all`
