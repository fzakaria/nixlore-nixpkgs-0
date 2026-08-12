From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: relax hardening for localthings custom component
Date: Wed, 12 Aug 2026 12:15:50 +0000
Message-ID: <551597.c5266673134@nixpkgs.nixlore.dev>
In-Reply-To: <551597@nixpkgs.nixlore.dev>
References: <551597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551597#issuecomment-5266673134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this should raise a warning.

For a NixOS user that is not actionable and just noise.

> cffi thinks that the potential DoS caused by this hardening rule is worse than potential RCE? (See https://cffi.readthedocs.io/en/latest/using.html#callbacks)

Raise it to the library that calls that?
Also Home Assistant thinks that all users are trusted anyhow as the permission model is not very strong.
