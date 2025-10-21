From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.firewall: trustedInterfaces not fully working with filterForward and checkReversePath
Date: Tue, 21 Oct 2025 11:35:17 +0000
Message-ID: <437920.c3426145674@nixpkgs.nixlore.dev>
In-Reply-To: <437920@nixpkgs.nixlore.dev>
References: <437920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437920#issuecomment-3426145674
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My given example `networking.firewall.interfaces.virbr0.allowedUDPPorts = [53, 67];` allows DHCP through though?

Ill try that instead of a blanket allow, thanks! I'll test it and update the wiki accordingly.
