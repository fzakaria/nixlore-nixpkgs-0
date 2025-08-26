From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql-workbench
Date: Tue, 26 Aug 2025 22:45:47 +0000
Message-ID: <437274.c3225960206@nixpkgs.nixlore.dev>
In-Reply-To: <437274@nixpkgs.nixlore.dev>
References: <437274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437274#issuecomment-3225960206
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `zstd` is no longer propagated in `libtiff` since https://github.com/NixOS/nixpkgs/pull/292568
