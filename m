From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Tue, 01 Sep 2026 05:00:47 +0000
Message-ID: <515601.c5489140134@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-5489140134
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ["Package naming" sectin in `pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) gives a different example:

> If there are multiple versions of a package, this should be reflected in the attribute names in all-packages.nix.
> 
> Example: json-c_0_9 and json-c_0_11

which suggests `gnupg_2_5`. This could be an opportunity to also rename `gnupg24` to `gnupg_2_4` and add the appropriate entries to [`pkgs/top-level/aliases.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix).

What do folks think about that path forward?
