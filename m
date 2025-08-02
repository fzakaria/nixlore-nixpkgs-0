From: "Qwerty-Space" <Qwerty-Space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Sat, 02 Aug 2025 10:42:42 +0000
Message-ID: <426790.c3146427188@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3146427188
X-GitHub-Login: Qwerty-Space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue it's removing complexity.
Instead of converting yaml to nix back to yaml, it's just copying or symlinking the yaml file to the correct location.

If it symlinks, then you could get away without having to rebuild for every configuration change, which you're going to do A LOT with glance.
