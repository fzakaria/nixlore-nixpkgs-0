From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Sun, 30 Nov 2025 00:15:34 +0000
Message-ID: <465718.r3520880904@nixpkgs.nixlore.dev>
In-Reply-To: <465718@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#pullrequestreview-3520880904
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff looks good now, you can also resolve review comments to keep track of them better (non-committer reviewers like me can't, for some reason).

One thing I noticed running it though, is that it on the first run it tries downloading a binary release (`kani-0.66.0-x86_64-unknown-linux-gnu.tar.gz`). Is there be any way to make kani skip that and build the binaries ourselves? Possibly by [building directly from source](https://model-checking.github.io/kani/build-from-source.html) instead of using `fetchCrate`.
