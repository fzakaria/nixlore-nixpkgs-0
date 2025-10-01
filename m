From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish
Date: Wed, 01 Oct 2025 17:47:17 +0000
Message-ID: <447625.c3357440535@nixpkgs.nixlore.dev>
In-Reply-To: <447625@nixpkgs.nixlore.dev>
References: <447625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447625#issuecomment-3357440535
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit it with a `nix build -f. fish --rebuild` and it built fine. The output hash did not match, but it built and tested fine.
