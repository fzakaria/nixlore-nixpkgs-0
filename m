From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: support multiple instances
Date: Mon, 03 Aug 2026 21:32:00 +0000
Message-ID: <548831.c5171960434@nixpkgs.nixlore.dev>
In-Reply-To: <548831@nixpkgs.nixlore.dev>
References: <548831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548831#issuecomment-5171960434
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see why. To me, this feels like an edge-case deployment-wise. Sure, there's software where this does make sense (e.g. gitlab/github runner), but Nextcloud already gives you strong user separation and if you want to have instance-level separation for different tenants, I don't see why these instances should live on the same system in the first place?

Feel free to explain your use-case, but right now this seems like a very large, expensive change with very little gain.

> explore a modular service alongside the current module, or take another direction?

I still think that's a massively flawed design (see the discussions in https://github.com/NixOS/nixpkgs/issues/428084).
I'm not going to stop people from adding that to nixpkgs, but I'll strongly believe this shouldn't be part of the scope of this maintainer team and I'm not going to guarantee anything beyond syntactic integrity.
