From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Sat, 27 Sep 2025 08:58:21 +0000
Message-ID: <437839.c3341426217@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3341426217
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If aider uses the python in the shell, if you modify the derivation to add a makewrapper to add a pythonpath the python used directly by aider, then this would force aider to use the nix python, correct ?

The problem becomes if aider wants access to something that isnt in the nix derivation.
Im still not clear on why that would be the case though. Im saying you can potentially modify the derivation if you need it to have access to something else. So override and add another dependency that you need (flake8 is something i think i remember aider trying to use )
