From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Tue, 05 May 2026 21:52:11 +0000
Message-ID: <513476.c4383425403@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4383425403
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebasing this one on master is looking pretty annoying conflict wise, especially when master ends up here because it's been quite a while since the other direction happened. I'd rather wait until then.
In the meantime, I thought I'd disable just the failing warp tests in sandbox, but now I can't reproduce any warp failures???

> I still can't build warp in the sandbox, it fails some tests.

I'm sure this was the case for at least months, can you still reproduce?

> Those are my build results if helpful since I have access to an aarch64-darwin machine locally.

Thanks, the `6 packages failed to build` seem to already be broken on `haskell-updates`
Btw, did you run nixpkgs-review with sandbox enabled?
