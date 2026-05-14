From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntsync: new module for improved wine/proton sync compat, enabled by default with Steam
Date: Thu, 14 May 2026 18:06:28 +0000
Message-ID: <516311.c4453390469@nixpkgs.nixlore.dev>
In-Reply-To: <516311@nixpkgs.nixlore.dev>
References: <516311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516311#issuecomment-4453390469
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I brought this up on Matrix, but I think the way to make this module actually useful is to add a second option that enables ntsync _when available_, and then set the Steam and other modules to enable that one. This way, people on all kernels will automatically get the best experience without weird module load errors.
