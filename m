From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfslicer
Date: Thu, 26 Mar 2026 17:38:56 +0000
Message-ID: <503771.c4136898059@nixpkgs.nixlore.dev>
In-Reply-To: <503771@nixpkgs.nixlore.dev>
References: <503771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503771#issuecomment-4136898059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest we remove the package. [Upstream](https://github.com/junrrein/pdfslicer) hasn't seen a commit in 6 years.
You could use e.g. [pdfarranger](https://search.nixos.org/packages?channel=unstable&query=pdfarranger&show=pdfarranger) instead.
