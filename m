From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 20:00:24 +0000
Message-ID: <431820.c3342011041@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342011041
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For apps that are cross compiled or cross platform it is not uncommon to open a directory like that and find the familiar bin, lib, and even etc or share directories inside of it
> 
> Except all of these are *NIX operating systems, no? Thus should be treated with the same *NIX compliance. Windows is not *NIX.

I think I might not have written clearly here. I meant when I install cross platform apps on Windows I find it is not uncommon to find that they create `C:\Program Files\MyApp\{bin,lib,etc,share}` just like they would expect to find on *NIX
