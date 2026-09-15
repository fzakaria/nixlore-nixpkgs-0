From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dms-shell: remove optional dependency options
Date: Tue, 15 Sep 2026 22:36:10 +0000
Message-ID: <563323.c5689017878@nixpkgs.nixlore.dev>
In-Reply-To: <563323@nixpkgs.nixlore.dev>
References: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323#issuecomment-5689017878
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this `enable` design is not the best. The problem is though, some of these features may be very important, like `matugen`, which is the basis of all DMS theming. Maybe we should make some of these deps into a wrapper instead, or make something like [`environment.gnome.excludePackages`](https://search.nixos.org/options?channel=26.05&query=gnome.&type=options#show=option%253Aenvironment.gnome.excludePackages)?
