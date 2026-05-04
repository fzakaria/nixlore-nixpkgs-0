From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add extraPackages
Date: Mon, 04 May 2026 16:39:09 +0000
Message-ID: <514937.c4372744511@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937#issuecomment-4372744511
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I'm against this. I don't think a window manager should silently install terminals / launchers.

That is exactly what `programs.sway` does, though. Do you think that should be changed?

Isn't it the point of the `programs.*` nixos modules to silently install things to help the program work properly without hassle?
