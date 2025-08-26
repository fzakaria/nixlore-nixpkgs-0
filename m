From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: cannot satisfy -package-id base-4.19.2.0-32b8
Date: Tue, 26 Aug 2025 16:50:57 +0000
Message-ID: <437144.c3224981863@nixpkgs.nixlore.dev>
In-Reply-To: <437144@nixpkgs.nixlore.dev>
References: <437144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437144#issuecomment-3224981863
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a clue when I tried running ghci.
```
$ ghci
Loaded package environment from /home/amy/.ghc/x86_64-linux-9.8.4/environments/default
GHCi, version 9.8.4: https://www.haskell.org/ghc/  :? for help
<command line>: cannot satisfy -package-id base-4.19.2.0-32b8
    (use -v for more information)
```
Hmm. I don't know where that  `/home/amy/.ghc/x86_64-linux-9.8.4/environments/default` came from. So I deleted it and now everything works.
