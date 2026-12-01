From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: expose metadata about ports
Date: Tue, 01 Dec 2026 09:52:55 +0000
Message-ID: <490640.c7307343385@nixpkgs.nixlore.dev>
In-Reply-To: <490640@nixpkgs.nixlore.dev>
References: <490640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490640#issuecomment-7307343385
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could also use this info for hardening:

- address families (`AF_UNIX`, `AF_INET`, `AF_INET6`)
- `CAP_NET_BIND_SERVICE` (when a port is below `net.ipv4.ip_unprivileged_port_start`)
- `UMask`

(`RestrictAddressFamilies` would need exhaustive info, so would be harder)
