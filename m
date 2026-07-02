From: "alexandrucaraus" <alexandrucaraus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: tailscaled network-online ordering is ineffective, combined with MagicDNS can break DNS
Date: Thu, 02 Jul 2026 17:21:57 +0000
Message-ID: <527403.c4868621882@nixpkgs.nixlore.dev>
In-Reply-To: <527403@nixpkgs.nixlore.dev>
References: <527403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527403#issuecomment-4868621882
X-GitHub-Login: alexandrucaraus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the problem that DNS stops working sometimes after a restart, quite often actually.
ping to 1.1.1.1 works but ping google.com does't. I figured it's DNS, and also remembered that I have tailscale, with 25.11 it was working nice, forgot about about it. Recently updated to 26.05 I was scratching my head about this, restarting routers multiple times and stuff.
What helps for me to bring it back is to restart the tailscaled service: 
`sudo systemctl restart tailscaled` though it's annoying.
