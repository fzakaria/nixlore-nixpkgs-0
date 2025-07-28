From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Mon, 28 Jul 2025 16:32:42 +0000
Message-ID: <428930.c3128061329@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3128061329
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce this stuff anymore.
I might have mixed up cert and key during deployment, and syncthing could then obviously not load the key.
I used [this](https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124772097) as a base and it works.
Thank you for your help and sorry for causing so much trouble 😭

Now I go back to waiting for the other syncthing issue in nixpkgs I opened, which is not a layer 8 problem (at least I hope)...
