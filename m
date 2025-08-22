From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Fri, 22 Aug 2025 16:39:53 +0000
Message-ID: <434827.c3214974760@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3214974760
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cudatoolkit-legacy-runfile` can probably be removed

I think we should do this (not necessarily part of this PR). There is nothing in nixpkgs that depends on it and keeping this makes cuda updates more work (because one has to download the huge runfile and compute a hash to put it in `pkgs/development/cuda-modules/cudatoolkit/releases.nix`)

+1 for keeping `cudatoolkit` though, this is still needed for some packages in nixpkgs
