From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Wed, 11 Mar 2026 07:53:39 +0000
Message-ID: <452254.c4037208295@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-4037208295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> attoparsec failure is https://github.com/haskell/attoparsec/issues/232, probably succeeds after restarting.

We keep having to restart it repeatedly.  That's frankly quite annoying, as there's no good way of restarting packages failed because of attoparsec (thousands).  Restarting all builds is possible but expensive.

As noone seems to care about this test failing, I guess we simply skip it?
