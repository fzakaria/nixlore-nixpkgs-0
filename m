From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Crashes upon launch when using harper x86_64 linux
Date: Wed, 08 Jul 2026 16:54:20 +0000
Message-ID: <539153.c4917182953@nixpkgs.nixlore.dev>
In-Reply-To: <539153@nixpkgs.nixlore.dev>
References: <539153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539153#issuecomment-4917182953
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm still unable to reproduce the issue on bf6982d and d407951 on my machine, which are the latest commits on master and nixos-unstable as i'm writing this, the derivation is depending on electron 41.9.1
i'll see what i can do, undoing the pin would mark the package as insecure since electron 40 is eol, would be annoying imo
