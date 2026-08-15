From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray: enable local networking on darwin to fix tests
Date: Sat, 15 Aug 2026 22:09:34 +0000
Message-ID: <553089.c5304464257@nixpkgs.nixlore.dev>
In-Reply-To: <553089@nixpkgs.nixlore.dev>
References: <553089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553089#issuecomment-5304464257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I have an alternative PR that disables the affected tests instead of disabling the sandbox: #553127

I think relaxing the sandbox is preferable, as it allows those tests to run on darwin (which is a good thing). Btw, please not that hydra.nixos.org is building all darwin packages with the sandbox completely disabled anyway.
