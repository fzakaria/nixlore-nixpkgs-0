From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [Backport release-26.11] libz: drop
Date: Sat, 05 Dec 2026 03:43:12 +0000
Message-ID: <597288.c7431285942@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288#issuecomment-7431285942
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All rebuilds on Darwin are good
Only surprise on aarch64 was osmscout failing to build, but it is failing on [hydra right now as well.](https://hydra.nixos.org/build/356158072)

All else built fine.
