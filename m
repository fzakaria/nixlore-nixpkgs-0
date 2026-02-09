From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 09:26:06 +0000
Message-ID: <485123.c3870449436@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870449436
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except things in wayland-sessions aren't always _compositors_, sometimes they are things like `startplasma-wayland`, which is just a shell script that brings up a bunch of systemd services, and that's not something uwsm _should_ handle.
