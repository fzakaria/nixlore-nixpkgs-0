From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Thu, 18 Jun 2026 00:57:39 +0000
Message-ID: <530138.c4736855178@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-4736855178
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PhiliPdB 
> Unfortunately running `nixpkgs-review` runs into the following error for me:
> ...
> So I cannot build the package?!
> Ran it multiple times and the output hash does not seem stable for me for some reason :/

Thanks for flagging this -- I tried to reproduce this again locally both via nixpkgs-review and by directly rebuilding the old proton-drive-cli.node_modules fixed-output derivation from the 0.4.2 revision. 

Both succeeded on my end with the earlier 0.4.2 commit, as well as with the most recent commit. If you're able to share the exact command or any other details around how it failed, I'm happy to keep investigating.
