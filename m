From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-module-xrdp: init at 0.2
Date: Mon, 19 Oct 2026 21:00:28 +0000
Message-ID: <566658.c6277215581@nixpkgs.nixlore.dev>
In-Reply-To: <566658@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658#issuecomment-6277215581
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, please, describe environment to reproduce audio functionality. For me, with:
> server Plasma 6 + Wayland + pipewire

I was able to get working sound in both Xfce and MATE. Also, the Plasma X11 session just got dropped in nixos-unstable so you'd have to use an alternative desktop environment anyways. When debugging I found it helpful to use `wpctl status` and manually running the script in `/etc/xdg/autostart/pipewire-xrdp.desktop`.
