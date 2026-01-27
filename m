From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 27 Jan 2026 16:06:11 +0000
Message-ID: <427528.c3806064577@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3806064577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good change on making the default NixOS desktop installation more secure and `systemd-analyze security` more happy. Such changes will never go without breaking something, especially if we retrofit it into such a core component, but having an option to opt-out of it is a good option to fix peoples setup until we can better handle their usecases.
Ideally we could detect usages of eduroam or tpm and then relax the sandbox or we add options where those are allowed per default and people can lock it more down.

Maybe it is also worth to take another look at the release notes and expand them with those specific usecases to put more attention to them.
