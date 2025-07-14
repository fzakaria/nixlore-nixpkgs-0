From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: adjust pnpm.fetchDeps parameter order
Date: Mon, 14 Jul 2025 18:11:44 +0000
Message-ID: <425149.c3070511468@nixpkgs.nixlore.dev>
In-Reply-To: <425149@nixpkgs.nixlore.dev>
References: <425149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425149#issuecomment-3070511468
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks good!
> > I'm just curious how does adding it to passthru help with treewides, I want to learn :) I understand that I can do something like `nix eval -f . bash-language-server.pnpmDeps.fetcherVersion`. When I'd do similar treewides, I'll grep for `fetcherVersion =`, put the results in a quickfix list, then do the change one by one (if it's a simpler change automate it with a macro) then review the diff.
> 
> Oh, that change is kinda unrelated to the main premise of this PR. I thought we could extend nix-update in the future to also update `fetcherVersion` along the hash. I tried to hint at this in the commit message.

My bad I misread your commit message a little

I'm still curious how other people do treewides (thought this PR might not be the right place)
