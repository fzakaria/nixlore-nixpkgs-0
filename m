From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 29 Mar 2025 12:39:52 +0000
Message-ID: <341215.c2763346614@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2763346614
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be needed for this to work without needing to loosen security?

There is still a lot to do compared to Qubes, there is little to no enforcements enabled right now, and many of them require complex setup, e.g sys-usb, sys-net and some other things, for which I develop nixos/qubes/oobe module that performs the initial setup. Lets move this discussion to Element chat, as I have a lot to say.

> In particular, this would mean that dom0 only runs code signed by a trusted source.

In NixOS cache every package is signed by hydra CI, and we trust our hydra https://hydra.nixos.org/
