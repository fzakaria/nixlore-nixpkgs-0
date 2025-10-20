From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.firewall: trustedInterfaces not fully working with filterForward and checkReversePath
Date: Mon, 20 Oct 2025 18:20:04 +0000
Message-ID: <437920.c3423246135@nixpkgs.nixlore.dev>
In-Reply-To: <437920@nixpkgs.nixlore.dev>
References: <437920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437920#issuecomment-3423246135
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you actually need the trusted interface?
> 
> The Arch Wiki for example only mentions about DNS/DHCP. Does `networking.firewall.interfaces.virbr0.allowedUDPPorts = [53, 67];` work for you instead of the trusted interface?
> 
> It might be dangerous to let VM to access arbitrary unopened ports (for some users)

Yes unfortunately, I need the firewall to be trusted so I can actually get a DHCP request through, and then I need the NAT to actually allow packets through.
