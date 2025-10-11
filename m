From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Sat, 11 Oct 2025 00:25:28 +0000
Message-ID: <449436.c3392657608@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#issuecomment-3392657608
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the PTR records for all Macs.
```
>>> host = socket.gethostname()
>>> host
'enormous-catfish.mac.nixos.org'
>>> addrinfo = socket.getaddrinfo(host, None, type=socket.SOCK_STREAM)
>>> addrinfo
[(<AddressFamily.AF_INET: 2>, <SocketKind.SOCK_STREAM: 1>, 6, '', ('142.132.140.199', 0))]
