From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 04:57:20 +0000
Message-ID: <454551.c3435096798@nixpkgs.nixlore.dev>
In-Reply-To: <454551@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#issuecomment-3435096798
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I thought it would be problematic in nixpkgs considering the module I wrote assume Niri is setup using systemd through niri-flake. However, I just checked and in Nixpkgs Niri is setup the same way. I can update the module here to closely match what I wrote upstream if you think it is a more desirable implementation.
> 
> I do think it would make the module more valuable and easy to set up to downstream users at least :)
> 
> If there ever were to become some non-systemd variant of niri in NixOS, it would also be possible to add a `enableSystemdIntegration` toggle.

Alrighty then, lemme commit and push the upstream module adapted for nixpkgs. Before I do: do you have a better name for the `niriUnit` option (this option corresponds to the name of the Niri user service unit the IIO-Niri user service wants and binds to) ?
