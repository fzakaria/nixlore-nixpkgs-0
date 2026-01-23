From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: nginx setup with ipv6 disabled
Date: Fri, 23 Jan 2026 11:12:39 +0000
Message-ID: <481515.c3789762366@nixpkgs.nixlore.dev>
In-Reply-To: <481515@nixpkgs.nixlore.dev>
References: <481515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481515#issuecomment-3789762366
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it strange/inconsistent to 'disable' ipv6 but then apparently still resolve `localhost` to and IPv6 address? At first glance that'd be the wider problem, more than the onlyoffice config.

I'm not sure about changing the default (also because it corresponds to the upstream default per https://github.com/search?q=org%3AONLYOFFICE%20DOCSERVICE_HOST_PORT&type=code), but I could see making it configurable.
