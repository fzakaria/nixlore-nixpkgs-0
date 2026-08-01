From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trilium-desktop (nixos-26.05)
Date: Sat, 01 Aug 2026 08:48:19 +0000
Message-ID: <546491.c5150690387@nixpkgs.nixlore.dev>
In-Reply-To: <546491@nixpkgs.nixlore.dev>
References: <546491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546491#issuecomment-5150690387
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is another independent component to this, that complicates matters a little. I don't have domain knowledge on this package; how likely is it for someone to be running trilium-server stand-alone without also using trilium-desktop from nixpkgs-26.05?

If that is indeed a valid use-case, what you could do in a case like this is offer both versions. It's totally okay to introduce a "new" package that contains the updated trilium desktop derivation. You can just copy paste; the old one (by definition) does not need to change, so this won't cause maintenance burden. Same with the module.
