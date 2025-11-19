From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 19 Nov 2025 10:59:22 +0000
Message-ID: <460845.r3482073659@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#pullrequestreview-3482073659
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could I ask what the reasoning for all the revision-versioned microhs packages is?

I know it is done with GHC, but that is an outlier for nixpkgs. With e.g. `gcc`, `clang`, `go`, etc there are only packages for the major versions with (deliberately) backwards incompatible changes
