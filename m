From: "CrazyChaoz" <CrazyChaoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: flaky reproducibility with erofs and squashfs
Date: Mon, 17 Aug 2026 09:27:47 +0000
Message-ID: <552280.c5314248669@nixpkgs.nixlore.dev>
In-Reply-To: <552280@nixpkgs.nixlore.dev>
References: <552280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552280#issuecomment-5314248669
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there other tools that copy store contents into a finished blob?
How about `nix-bundle` ?

I _believe_  it is the tools fault for not automatically normalizing everything, but idk if it is reasonable to just assume **all** tools behave / will behave reproducibly, especially since it is only ever apparent on a second machine with different settings if something is faulty.
