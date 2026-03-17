From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: harden systemd service
Date: Tue, 17 Mar 2026 22:53:39 +0000
Message-ID: <487933.c4078486515@nixpkgs.nixlore.dev>
In-Reply-To: <487933@nixpkgs.nixlore.dev>
References: <487933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487933#issuecomment-4078486515
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you arrive at these hardening parameters? Is there some upstream resource for that, or did you go through the permissions yourself?

As far as I know, `lldap` does not provide a systemd service in its repository, nor documentation about the exact privileges it requires.
I configured the ones that I found relevant regarding what `lldap` does and which privileges it does not need.
These settings work when using NixOS tests, and on my system for several months now, **but** it is based on my configuration, and I might have overlooked a use case so let me know if that is the case.
