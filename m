From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: ovpn-dco
Date: Sun, 07 Sep 2025 08:12:27 +0000
Message-ID: <440466.c3263578588@nixpkgs.nixlore.dev>
In-Reply-To: <440466@nixpkgs.nixlore.dev>
References: <440466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440466#issuecomment-3263578588
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ openvpn3 session-start --help
openvpn3: session-start - Start a new VPN session

   -h | --help                 - This help screen
   -c | --config CONFIG-FILE   - Configuration file to start directly
   -p | --config-path CONFIG-PATH
                               - Configuration path to an already imported configuration
        --persist-tun          - Enforces persistent tun/seamless tunnel (requires --config)
        --timeout SECS         - Connection attempt timeout (default: infinite)
        --background           - Starts the connection in the background after basic credentials are provided
        --dco BOOL             - Start the connection using Data Channel Offload kernel acceleration
```

do you have DCO enabled in your config (profile)?
