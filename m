From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5: 1.14.6 -> 2.2.0
Date: Sun, 29 Nov 2026 01:49:38 +0000
Message-ID: <592191.c7249038622@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191#issuecomment-7249038622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea why this would break `python3Packages.xarray`'s tests?
We should probably add it to hdf5's `passthru.tests`.
