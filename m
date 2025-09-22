From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Mon, 22 Sep 2025 16:57:42 +0000
Message-ID: <445213.c3320193057@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3320193057
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten Looks like a side effect of https://github.com/NixOS/nix/commit/88b7db1ba455926868dd61f5ea39e454e5fb0433, maybe it is worth discussing this with Nix upstream.

That being said, `unixPathMax 104` seems *wrong*, I wonder where it comes from. All I've seen from Googling is that `PATH_MAX` is typically 1024 on macOS which would be plenty.
