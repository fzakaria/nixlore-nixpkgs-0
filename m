From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.20.0 -> 2.20.3
Date: Sun, 08 Mar 2026 19:47:13 +0000
Message-ID: <493762.c4019859644@nixpkgs.nixlore.dev>
In-Reply-To: <493762@nixpkgs.nixlore.dev>
References: <493762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493762#issuecomment-4019859644
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the headsup, @mana-byte! :muscle: 

Seems like the failure of `bbot` should not be covered here, as it failed unrelated to the changes introduced with the ansible version bump, see https://hydra.nixos.org/build/322100868.
I'll try to fix it in another branch but couldn't get `cloudcheck` to build in a more recent version (some maturin shenanigans with curl and perl :zombie:)
