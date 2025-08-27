From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 17:00:14 +0000
Message-ID: <427145.c3229010110@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3229010110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With changes to `flac` and `gssdp_1_6` merged, the rebuild numbers now look like this:
- `pandoc`: Rebuild: linux 1592, darwin 298
- haskell generic builder: Rebuild: linux 9338, darwin 7919

(they will need to go through the full staging cycle, before they become visible on haskell-updates)

I think these are numbers were we can talk about `haskell-updates-next`, WDYT?

What numbers would we need to talk about doing `haskell-updates` -> `master` directly again, without an intermediate branch? Of course, we would need to build the `haskell-updates` branch on all 4 platforms again, but there'd still be a gap between `release.nix` and `release-haskell.nix`.
