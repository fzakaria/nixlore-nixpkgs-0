From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: allow overriding default ssh opts via environment
Date: Mon, 06 Jul 2026 14:32:14 +0000
Message-ID: <538973.c4893990558@nixpkgs.nixlore.dev>
In-Reply-To: <538973@nixpkgs.nixlore.dev>
References: <538973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538973#issuecomment-4893990558
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Users who configure their own
> > connection sharing (to reuse an interactive master and the port
> > forwards attached to it, e.g. an agent socket forwarded with
> > RemoteForward) get a second connection per deploy.
> 
> I can't see this being a real problem and I would really like to avoid adding more complexity here.

It is for me, I rely on https://codeberg.org/r-vdp/polkit-stdin-agent and it's super annoying that nixos-rebuild kills the socket forward every time.
