From: "LukeCarrier" <LukeCarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: better way to disable update checks
Date: Thu, 28 May 2026 16:55:28 +0000
Message-ID: <524793.c4566358594@nixpkgs.nixlore.dev>
In-Reply-To: <524793@nixpkgs.nixlore.dev>
References: <524793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524793#issuecomment-4566358594
X-GitHub-Login: LukeCarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> firefoxpwa is not a native messaging host, it's some kind of a custom weird thing that tries to absorb the internals of the Firefox package, I have no idea what's going on there.

A component of it is, but I don't yet know if that's why it breaks because I haven't debugged it:

https://github.com/NixOS/nixpkgs/blob/3024fbac7b2d03d0763d25f986a2629bc001b459/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix#L113-L118

Didn't mean to sound accusatory, just giving you a heads up that this change broke my system and it likely broke some tests.
