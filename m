From: "alexanderniebuhr" <alexanderniebuhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman fails to connect container to macvlan network after netavark transition
Date: Sat, 21 Oct 2023 08:29:19 +0000
Message-ID: <250263.c1773717361@nixpkgs.nixlore.dev>
In-Reply-To: <250263@nixpkgs.nixlore.dev>
References: <250263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250263#issuecomment-1773717361
X-GitHub-Login: alexanderniebuhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have the same issue.
Searching on StackOverflow it seems on fedora the solution is to start the socket. https://stackoverflow.com/a/76642475

I wonder how that would be in NixOS world.
