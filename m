From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 16:57:51 +0000
Message-ID: <435597.c3211409048@nixpkgs.nixlore.dev>
In-Reply-To: <435597@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#issuecomment-3211409048
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might say something like:

> Nixpkgs generally and CI specifically [do not use aliases](https://github.com/NixOS/nixpkgs/blob/ce9979ec1cdf56d0d5f159018c3f0cd829af684e/pkgs/top-level/release-outpaths.nix#L28), because we want to ensure that aliases do not become load-bearing parts of evaluation.
