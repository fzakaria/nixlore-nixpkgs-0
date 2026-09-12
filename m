From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Sat, 12 Sep 2026 11:43:22 +0000
Message-ID: <527821.c5645669534@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#issuecomment-5645669534
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli Thanks for merging, could you elaborate on the changes you'd like to see in the module?

There's a bit of discussion around the VM test, and how to integrate iocaine with reverse proxies. Might be good to have the VM test properly wire it together with ngnix, and test it end to end. @mweinelt had some opinions on how to do the ngnix config as well.
