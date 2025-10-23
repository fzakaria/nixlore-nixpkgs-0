From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 04:55:47 +0000
Message-ID: <454551.c3435091799@nixpkgs.nixlore.dev>
In-Reply-To: <454551@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#issuecomment-3435091799
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it would be problematic in nixpkgs considering the module I wrote assume Niri is setup using systemd through niri-flake. However, I just checked and in Nixpkgs Niri is setup the same way. I can update the module here to closely match what I wrote upstream if you think it is a more desirable implementation.

I do think it would make the module more valuable and easy to set up to downstream users at least :)

If there ever were to become some non-systemd variant of niri in NixOS, it would also be possible to add a `enableSystemdIntegration` toggle.
