From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: drop
Date: Wed, 27 Aug 2025 21:08:02 +0000
Message-ID: <437435.c3229745912@nixpkgs.nixlore.dev>
In-Reply-To: <437435@nixpkgs.nixlore.dev>
References: <437435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437435#issuecomment-3229745912
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's sort of public, sort of private, and is _extremely_ Google-centric. Neat software, just not packaged for Nix yet... and I suspect never will be unless someone actually uses it outside of the Googleplex.

A lot of software shares this kind of genesis, e.g. look at `bazel`. Nixifying this software reduces the chance that package authors find no way other than fetching the binary blobs Google provides for whatever platforms they decide.
