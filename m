From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 13 Aug 2026 16:57:05 +0000
Message-ID: <551532.c5283809681@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5283809681
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it works fully

```sh
nixpkgs  proton-vpn-update 📦                                                                                                                                                                                                                                                    14s
❯ ./result/bin/protonvpn    
Usage: protonvpn [OPTIONS] COMMAND [ARGS]...

   ____            _               __     ______  _   _
  |  _ \ _ __ ___ | |_ ___  _ __   \ \   / /  _ \| \ | |
  | |_) | '__/ _ \| __/ _ \| '_ \   \ \ / /| |_) |  \| |
  |  __/| | | (_) | || (_) | | | |   \ V / |  __/| |\  |
  |_|   |_|  \___/ \__\___/|_| |_|    \_/  |_|   |_| \_| 1.0.3 

  Proton VPN command-line interface for Linux.

Options:
  -v, --verbose  Show detailed output during command execution
  -h, --help     Show this message and exit.

Commands:
  signin      Sign in to Proton VPN with your credentials.
  signout     Sign out from Proton VPN and clear local credentials.
  info        Display your Proton VPN account information.
  connect     Connect to Proton VPN server.
  disconnect  Disconnect from current VPN server.
  status      Show current VPN connection status.
  servers     View available servers.
  countries   Discover all countries where Proton VPN servers are available.
  cities      Discover cities where servers are available in a specific
              country.
  config      Configure Proton VPN settings.

  Examples:
    protonvpn signin                      # Sign in
    protonvpn connect                     # Connect to fastest server
    protonvpn connect --country US        # Connect to US
    protonvpn config list                 # View settings
    protonvpn disconnect                  # Disconnect
  
  Quick Start:
    1. Sign in:    protonvpn signin
    2. Connect:    protonvpn connect
    3. Disconnect: protonvpn disconnect
  
  Get Command Help:
    protonvpn [command] --help
  
  Documentation:
    https://protonvpn.com/support/linux-cli
  
  Support:
    https://protonvpn.com/support-form
    support@protonvpn.com

nixpkgs  proton-vpn-update 📦                                                                                                                                                                                                                                                     1s
❯ ./result/bin/protonvpn connect --country NL
Connected to NL#789 in Amsterdam, Netherlands. 
Your new IP address is 205.147.16.59.

Port forwarding is active on this server.
To get your forwarded port, run the natpmpc setup script.
Guide: https://protonvpn.com/support/port-forwarding-manual-setup#linux

nixpkgs  proton-vpn-update 📦                                                                                                                                                                                                                                                     1s
❯ 
```
