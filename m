From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 14:03:44 +0000
Message-ID: <442886.c3289571324@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289571324
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, this isn't a thing yet? I don't think I ever used it, but I am surprised. Like... how?

I think because most users are _not_ directly calling this function instead relying on `<nixos-config>` rather than `-f` when calling `nixos-rebuild`. People that want a more controlled experience are using flakes. I think this style of configuration has just slipped the cracks, but I think it's what we should be promoting while flakes are stabilising and I intend to try to add some docs to nix.dev once this is merged (assuming it does get merged).
