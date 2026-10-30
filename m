From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reframe: add to module-list.nix, switch to freeformType
Date: Fri, 30 Oct 2026 00:49:23 +0000
Message-ID: <521128.c6512139087@nixpkgs.nixlore.dev>
In-Reply-To: <521128@nixpkgs.nixlore.dev>
References: <521128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521128#issuecomment-6512139087
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan Huh, I swear this worked when I last checked... Sorry!
I might have forgotten to test after applying the review feedback from @isabelroses about removing `attrsOf`, that sounds plausible. I don't remember the exact testing setup I used, but I did try my best to test it.

I also apparently dodged this issue getting reported earlier by NixOS reframe users generating config files through templates to avoid putting the password in the store.
