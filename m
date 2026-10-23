From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunspellDicts.fr-*: 5.3 -> 7.7, dicollecte.org -> grammalecte.net; fr-moderne: remove
Date: Fri, 23 Oct 2026 13:19:46 +0000
Message-ID: <546121.r5628793786@nixpkgs.nixlore.dev>
In-Reply-To: <546121@nixpkgs.nixlore.dev>
References: <546121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546121#pullrequestreview-5628793786
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If removing `hunspellDicts.fr-moderne`, it should be added to `pkgs/top-level/aliases.nix` to make end-users aware why their configuration has stopped working. [Reference](https://github.com/NixOS/nixpkgs/blob/47d30a23c646bd36404d924efcec16e04d424018/pkgs/README.md?plain=1#L702-L713).

Because of the proximity to the release of NixOS 26.11, this will likely have to target NixOS 27.05 instead, as breaking changes will [soon be restricted](https://github.com/NixOS/nixpkgs/issues/567567).
