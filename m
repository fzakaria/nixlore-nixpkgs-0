From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 4.0.19.2979 -> 4.0.20.3014
Date: Sat, 10 Oct 2026 17:46:33 +0000
Message-ID: <565157.c6100413791@nixpkgs.nixlore.dev>
In-Reply-To: <565157@nixpkgs.nixlore.dev>
References: <565157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565157#issuecomment-6100413791
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @purcell. I held off to not step on the toes of #491217, but you're right it makes sense to include now. I added the `DOTNET_SYSTEM_NET_DISABLEIPV6=1` test flag to this PR.
