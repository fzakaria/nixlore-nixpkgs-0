From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Sat, 05 Sep 2026 03:16:33 +0000
Message-ID: <533343.c5548986588@nixpkgs.nixlore.dev>
In-Reply-To: <533343@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#issuecomment-5548986588
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not tested it, but I've come across another issues where switching to resolved does not symlink `/run/systemd/resolve/stub-resolv.conf` to `/etc/resolv.conf`. My guess is that this PR would fix that as it is a similar issue.
