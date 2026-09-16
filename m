From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask: 2026.7.1 -> 2026.8.0
Date: Wed, 16 Sep 2026 20:37:33 +0000
Message-ID: <558699.c5704157342@nixpkgs.nixlore.dev>
In-Reply-To: <558699@nixpkgs.nixlore.dev>
References: <558699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558699#issuecomment-5704157342
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dask has surpassed 500 rebuilds 

I now, but this 500 threshold is ~subjective. 500 heavy compiled packages are significantly different than 500 ~mostly python rebuilds. Also, this PR fixes some stuff on `master`. That's why I'd prefer having it there directly.
