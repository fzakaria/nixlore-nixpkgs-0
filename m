From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 21:49:29 +0000
Message-ID: <533760.rc3890630595@nixpkgs.nixlore.dev>
In-Reply-To: <533760.rc3888199535@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.rc3888199535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3890630595
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1341,6 +1341,7 @@ in
>    overlayfs = runTest ./overlayfs.nix;
>    owi = runTest ./owi.nix;
>    owncast = runTest ./owncast.nix;
> +  oxibooru = handleTest ./oxibooru.nix { };

I get an infinite recursion when switching with runTest. I used the same setup as szurubooru, which has the same issue and I don't know how to fix it
