From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Thu, 19 Nov 2026 16:41:00 +0000
Message-ID: <533760.rc4631939312@nixpkgs.nixlore.dev>
In-Reply-To: <533760.rc3888199535@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.rc3888199535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r4631939312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1341,6 +1341,7 @@ in
>    overlayfs = runTest ./overlayfs.nix;
>    owi = runTest ./owi.nix;
>    owncast = runTest ./owncast.nix;
> +  oxibooru = handleTest ./oxibooru.nix { };

The arguemnts to runTest are different. Did you adjust that?
