From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: 0.2.14 -> 0.3.1
Date: Tue, 09 Sep 2025 08:58:44 +0000
Message-ID: <438056.c3269619413@nixpkgs.nixlore.dev>
In-Reply-To: <438056@nixpkgs.nixlore.dev>
References: <438056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438056#issuecomment-3269619413
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was a slightly too anticipated merge @prusnak. Although the package is currently not building on `master` with CUDA support, neither was this update.
As this does not introduce any regression per say, I don't feel like we need to revert it. Nonetheless, we may want to be slightly more thorough in our testing before merging next time.

Thanks anyway for the attention :)
