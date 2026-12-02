From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Wed, 02 Dec 2026 17:53:26 +0000
Message-ID: <589604.c7353744439@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7353744439
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Svenum that is what we are semi using now, however that does not allow ye to grant a role admin access (which is what we need) because we want to allow our admins to just sign in with their own accounts and manage the server without needing to login as the root account.

Before pelican got added to Nix we had packaged up pelican ourselves but hadnt gotten plugins working, so I was quite happy when I saw that there were references to plugins in yer implementation :3


EDIT: just looked at teh code for it and seems that that might not support groups either....
