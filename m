From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: ovpn-dco
Date: Sun, 07 Sep 2025 07:45:31 +0000
Message-ID: <440466.c3263565235@nixpkgs.nixlore.dev>
In-Reply-To: <440466@nixpkgs.nixlore.dev>
References: <440466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440466#issuecomment-3263565235
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://openvpn.net/as-docs/tutorials/tutorial--turn-on-openvpn-dco.html#step-3--verify-openvpn-dco-is-now-in-use

https://github.com/user-attachments/assets/a1679cf4-2f0f-449f-8db0-84a12458bd63

and "ovpn" is really not there...
```
 ip -details link show tun0
13: tun0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UNKNOWN mode DEFAULT group default qlen 500
    link/none  promiscuity 0 allmulti 0 minmtu 68 maxmtu 65535 
    tun type tun pi off vnet_hdr off persist off addrgenmode random numtxqueues 1 numrxqueues 1 gso_max_size 65536 gso_max_segs 65535 tso_max_size 65536 tso_max_segs 65535 gro_max_size 65536 gso_ipv4_max_size 65536 gro_ipv4_max_size 65536 
```
client config

https://github.com/user-attachments/assets/5b74a3bd-cbd2-4294-82b5-a4764fa18248
