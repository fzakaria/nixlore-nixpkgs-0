From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Tue, 14 Jul 2026 22:45:51 +0000
Message-ID: <526193.c4974707423@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4974707423
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I opened https://github.com/hyprwm/Hyprland/pull/15411 to use rtkit to gain real-time.
> 
> is that more than a workaround?

Yes, this is the proper way to get real-time scheduler permissions on a modern Linux desktop, it's what pipewire or your browser uses.
