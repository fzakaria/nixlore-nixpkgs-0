From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: adjust pnpm.fetchDeps parameter order
Date: Mon, 14 Jul 2025 18:04:20 +0000
Message-ID: <425149.r3017285292@nixpkgs.nixlore.dev>
In-Reply-To: <425149@nixpkgs.nixlore.dev>
References: <425149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425149#pullrequestreview-3017285292
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good!

I'm just curious how does adding it to passthru help with treewides, I want to learn :)
I understand that I can do something like `nix eval -f . bash-language-server.pnpmDeps.fetcherVersion`. When I'd do similar treewides, I'll grep for `fetcherVersion =`, put the results in a quickfix list, then do the change one by one (if it's a simpler change automate it with a macro) then review the diff.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
