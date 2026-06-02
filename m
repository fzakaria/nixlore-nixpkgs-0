From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Tue, 02 Jun 2026 18:56:11 +0000
Message-ID: <479037.c4606057784@nixpkgs.nixlore.dev>
In-Reply-To: <479037@nixpkgs.nixlore.dev>
References: <479037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479037#issuecomment-4606057784
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This complains about a zlib failure. It reminds me of an issue I fixed [here](https://github.com/PetarKirov/dlang.nix/pull/168).

That problem was only supposed to affect dmd versions older than 2.108.0 though, and Nixpkgs dmd is currently 2.110.0, so I'm not sure it's the same issue.
