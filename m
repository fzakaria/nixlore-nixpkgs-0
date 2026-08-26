From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.21 -> 2.7.7
Date: Wed, 26 Aug 2026 15:45:40 +0000
Message-ID: <507810.c5427636012@nixpkgs.nixlore.dev>
In-Reply-To: <507810@nixpkgs.nixlore.dev>
References: <507810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507810#issuecomment-5427636012
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears that the NixOS test needs to be updated to include a snakeoil cert:

```
ovpnserver # [   36.121676] openvpn[843]: Options error: DEPRECATION: No tls-client or tls-server option in configuration detected. OpenVPN 2.8 will remove the functionality to run a VPN without TLS. See the examples section in the manual page for examples of a similar quick setup with peer-fingerprint. OpenVPN 2.7 allows using this configuration when using --allow-deprecated-insecure-static-crypto but you should move to a proper configuration using TLS as soon as possible.
```

Also for the future:

```
ovpnserver # [   36.116407] openvpn[843]: DEPRECATED OPTION: The option --secret is deprecated.
ovpnserver # [   36.118371] openvpn[843]: DEPRECATED OPTION: The option --secret is deprecated.
```
