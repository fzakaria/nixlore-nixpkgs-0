From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanoemoji: 0.15.9 -> 0.16.0
Date: Thu, 13 Aug 2026 00:58:44 +0000
Message-ID: <551514.c5274633402@nixpkgs.nixlore.dev>
In-Reply-To: <551514@nixpkgs.nixlore.dev>
References: <551514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551514#issuecomment-5274633402
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a hash mismatch too. I don't have source path that produces the previous hash, but from the above nixpkgs-review result I downloaded the produced path and compared it to the one with the new hash: https://gist.github.com/gepbird/231038353348c5df9227755eb4bd83f5.

The only changes seem to be nix store paths, it should be safe to update to the new hash.
