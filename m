From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/jitsi-meet: bogus behaviour for merging of whiteboard config option with non-secure domain
Date: Sun, 23 Nov 2025 18:50:03 +0000
Message-ID: <464104.c3568235705@nixpkgs.nixlore.dev>
In-Reply-To: <464104@nixpkgs.nixlore.dev>
References: <464104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464104#issuecomment-3568235705
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, recursiveUpdate should never be used in NixOS. IMO a treewide wouldn't be a bad idea even.
