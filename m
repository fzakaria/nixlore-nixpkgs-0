From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.15
Date: Thu, 29 Jan 2026 17:36:54 +0000
Message-ID: <460557.c3819206854@nixpkgs.nixlore.dev>
In-Reply-To: <460557@nixpkgs.nixlore.dev>
References: <460557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460557#issuecomment-3819206854
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't this define a systemd user service?
> 
> Looking into this a bit, it doesnt appear any of the other methods of installation provide a systemd service, I could do it, but isnt this app more of a once off while you are using Stremio?

I don't get this argument that you haven't seen it elsewhere. Why does it matter if others haven't packaged a systemd service if that makes sense for it? It's a service. It can also be connected to from other devices. Seems like a no brainer to me.
