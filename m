From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Thu, 28 May 2026 16:50:56 +0000
Message-ID: <523948.c4566324427@nixpkgs.nixlore.dev>
In-Reply-To: <523948@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#issuecomment-4566324427
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this PR on my hardware with GNOME/i3/sway/niri, and it seems to work for all of them. I can replicate that in a VM as well, except for niri, which seems to have some trouble starting in VMs for me, even without a greeter.
