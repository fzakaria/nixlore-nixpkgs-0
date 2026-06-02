From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Tue, 02 Jun 2026 12:13:41 +0000
Message-ID: <523332.c4602262614@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4602262614
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything that should be ported to other diplay managers? I suspect that recent breakages in GDM may have comparable root causes in other managers.

This was caused by a change in GDM itself. The upstream code works as-is on most distros because they have `gnome-session` in `/usr/bin` and they have `/usr/bin` in their default `PATH`. Neither of those assumptions hold on NixOS.
