From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobra-cli: fix generated zsh completion function
Date: Mon, 08 Sep 2025 13:32:22 +0000
Message-ID: <441206.c3266342767@nixpkgs.nixlore.dev>
In-Reply-To: <441206@nixpkgs.nixlore.dev>
References: <441206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441206#issuecomment-3266342767
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that a [fix for the main breakage](https://github.com/spf13/cobra-cli/commit/32da3841efedf7633fbae57906d1ebd226285311) is available on [cobra-cli's master](https://github.com/spf13/cobra-cli/). However the commit was never part of a tagged release. Also, this substitution includes the addition of a line which allows for direct sourcing which was introduced by later cobra versions and never made it into cobra-cli's master.

If bumping the upstream version to a non tagged commit is preferred to substituting files, then I have an alternative commit here: https://github.com/BronzeDeer/nixpkgs/commit/2f47768dafb34e59324c34b2e4a291164944845a
