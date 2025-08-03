From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Sun, 03 Aug 2025 20:17:57 +0000
Message-ID: <430657.c3148674785@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#issuecomment-3148674785
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to squash the commits, but I have no strong preference.

Another nitpick: The commit titles could be made a bit more concise and use imperative voice (second commit), with additional information in the body:

> linux-manual: make scripts executable for patchShebangs
> 
> patchShebangs ignores non‐executable files, resulting in build errors if /usr/bin/env is unavailable.


> linux-manual: provide scripts to patch as list
> 
> This avoids repetition and permits easier expansion.
