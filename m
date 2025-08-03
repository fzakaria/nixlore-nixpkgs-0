From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: use buildFHSEnv
Date: Sun, 03 Aug 2025 19:24:00 +0000
Message-ID: <428926.c3148647933@nixpkgs.nixlore.dev>
In-Reply-To: <428926@nixpkgs.nixlore.dev>
References: <428926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428926#issuecomment-3148647933
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Eigenwallet on version 2.0.3 downloads the `monero-wallet-rpc` binary which
> 
> We happen to have this binary in `monero-cli`. Could you just patch this package to use this binary instead? `buildFHSEnv` is not very welcomed and mostly used for proprietary apps.

I spoke to the author of eigenwallet and there is no way to keep it from downloading the binary. That said, he also mentioned that the upcoming version 3.0.0 should not have this issue, since it doesn't rely on this binary.

I will try to build from source, but as I've said in the PR creating this package, this requires building the entire monero crate, which, on my system, uses up all 40GB of RAM.
