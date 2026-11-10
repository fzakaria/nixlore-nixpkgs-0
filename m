From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: Add package to systemPackages
Date: Tue, 10 Nov 2026 17:04:40 +0000
Message-ID: <586079.c6773784463@nixpkgs.nixlore.dev>
In-Reply-To: <586079@nixpkgs.nixlore.dev>
References: <586079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586079#issuecomment-6773784463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `writeShellApplication` makes wrappers look quite a bit cleaner, if they become scripts instead of a single call.

I'm fine with using `systemd-run` or `runuser`,  but no SUID wrapper please.

Also, is there still the footgun where forgejo launches the webserver when called without any args?
