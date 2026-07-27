From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Mon, 27 Jul 2026 20:38:14 +0000
Message-ID: <546382.c5096557971@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#issuecomment-5096557971
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks quite sensible. Please let me know if you need anything from nom to improve this/make this work.

The one possibly nom related issue is the one that @SandaruKasa [highlighted](https://github.com/NixOS/nixpkgs/pull/546382#discussion_r3660617255): `nix build` and `nom build` aren't equivalent in where they'll accept options.
