From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support more metadata in Nixpkgs PR Tracker?
Date: Thu, 23 Oct 2025 12:35:09 +0000
Message-ID: <454866.c3436695337@nixpkgs.nixlore.dev>
In-Reply-To: <454866@nixpkgs.nixlore.dev>
References: <454866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454866#issuecomment-3436695337
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a nixpkgs issue - I recommend filing issues in the bugtrackers for those specific nixpkgs trackers instead.

https://git.qyliss.net/pr-tracker/about/
https://github.com/ocfox/nixpkgs-tracker/issues

> What is the recommended way to find out the exact PR that merge the fix into these branches?
> 
> * master

`staging-next -> master` will always be
https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+staging-next+author%3Avcunat

> * nixos-unstable-small
> 
> * nixpkgs-unstable
> 
> * nixos-unstable

There is no PR. Hydra builds it and advances these branches automatically.
